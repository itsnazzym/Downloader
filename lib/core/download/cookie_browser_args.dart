import 'dart:io';

import 'package:flutter/foundation.dart';

class CookieBrowserArgs {
  static const String defaultBrowser = 'firefox';

  /// Setting value that lets the app choose the browser itself.
  static const String auto = 'auto';

  /// Preference order: Firefox first, because yt-dlp can read its cookies.
  static const _preference = [
    'firefox',
    'chrome',
    'edge',
    'brave',
    'vivaldi',
    'opera',
  ];

  static const _chromium = {'chrome', 'edge', 'brave', 'vivaldi', 'opera'};

  /// Chromium 127 and later encrypt cookies on Windows with a key only the
  /// browser can use, so yt-dlp cannot read them (yt-dlp issue 10927).
  static const _appBoundFromMajor = 127;

  /// Profile folder of [browser] on this machine, or null when unknown.
  static String? _profileDir(String browser) {
    final env = Platform.environment;
    if (Platform.isWindows) {
      final local = env['LOCALAPPDATA'];
      final roaming = env['APPDATA'];
      switch (browser) {
        case 'firefox':
          return roaming == null ? null : '$roaming\\Mozilla\\Firefox\\Profiles';
        case 'opera':
          return roaming == null ? null : '$roaming\\Opera Software\\Opera Stable';
        case 'chrome':
          return local == null ? null : '$local\\Google\\Chrome\\User Data';
        case 'edge':
          return local == null ? null : '$local\\Microsoft\\Edge\\User Data';
        case 'brave':
          return local == null
              ? null
              : '$local\\BraveSoftware\\Brave-Browser\\User Data';
        case 'vivaldi':
          return local == null ? null : '$local\\Vivaldi\\User Data';
      }
    } else if (Platform.isMacOS) {
      final home = env['HOME'];
      if (home == null) return null;
      const base = '/Library/Application Support';
      switch (browser) {
        case 'firefox':
          return '$home$base/Firefox/Profiles';
        case 'chrome':
          return '$home$base/Google/Chrome';
        case 'edge':
          return '$home$base/Microsoft Edge';
        case 'brave':
          return '$home$base/BraveSoftware/Brave-Browser';
      }
    } else if (Platform.isLinux) {
      final home = env['HOME'];
      if (home == null) return null;
      switch (browser) {
        case 'firefox':
          return '$home/.mozilla/firefox';
        case 'chrome':
          return '$home/.config/google-chrome';
        case 'brave':
          return '$home/.config/BraveSoftware/Brave-Browser';
      }
    }
    return null;
  }

  /// Installed browsers that have a profile, in preference order.
  static List<String> installedBrowsers() {
    final found = <String>[];
    for (final browser in _preference) {
      final dir = _profileDir(browser);
      try {
        if (dir != null && Directory(dir).existsSync()) found.add(browser);
      } catch (_) {}
    }
    return found;
  }

  /// First installed browser with a profile (kept for callers that only need
  /// to know whether any browser is present).
  static String? probeInstalledBrowser() {
    final installed = installedBrowsers();
    return installed.isEmpty ? null : installed.first;
  }

  @visibleForTesting
  static int? parseMajorVersion(String text) =>
      int.tryParse(text.trim().split('.').first);

  @visibleForTesting
  static bool isAppBoundEncrypted(
    String browser,
    int? major, {
    required bool windows,
  }) =>
      windows &&
      major != null &&
      _chromium.contains(browser) &&
      major >= _appBoundFromMajor;

  /// Major version of a Chromium browser, from its `Last Version` file.
  static int? _chromiumMajor(String browser) {
    final dir = _profileDir(browser);
    if (dir == null) return null;
    try {
      final file = File('$dir${Platform.pathSeparator}Last Version');
      return file.existsSync() ? parseMajorVersion(file.readAsStringSync()) : null;
    } catch (_) {
      return null;
    }
  }

  /// Can yt-dlp read [browser]'s cookies? Judged without running anything:
  /// a browser that already failed this session, or a Chromium on Windows
  /// whose cookies are app-bound encrypted, is not readable.
  static bool _isReadable(String browser) {
    if (_unreadable.contains(browser)) return false;
    if (_chromium.contains(browser) && Platform.isWindows) {
      return !isAppBoundEncrypted(
        browser,
        _chromiumMajor(browser),
        windows: true,
      );
    }
    return true;
  }

  /// When the cookie store of [browser] last changed (its freshest login).
  static DateTime? _cookieStamp(String browser) {
    final dir = _profileDir(browser);
    if (dir == null) return null;
    try {
      if (browser == 'firefox') {
        DateTime? newest;
        for (final entity in Directory(dir).listSync(followLinks: false)) {
          if (entity is! Directory) continue;
          final db = File('${entity.path}${Platform.pathSeparator}cookies.sqlite');
          if (!db.existsSync()) continue;
          final modified = db.lastModifiedSync();
          if (newest == null || modified.isAfter(newest)) newest = modified;
        }
        return newest;
      }
      for (final relative in ['Default\\Network\\Cookies', 'Default\\Cookies']) {
        final db = File('$dir\\$relative');
        if (db.existsSync()) return db.lastModifiedSync();
      }
    } catch (_) {}
    return null;
  }

  /// Pure choice rule: among the readable [installed] browsers take the one
  /// whose cookies changed most recently; without timestamps, the first.
  @visibleForTesting
  static String? pickAuto({
    required List<String> installed,
    required bool Function(String browser) isReadable,
    DateTime? Function(String browser)? cookieStamp,
  }) {
    String? best;
    DateTime? bestStamp;
    for (final browser in installed) {
      if (!isReadable(browser)) continue;
      final stamp = cookieStamp?.call(browser);
      if (best == null ||
          (stamp != null && (bestStamp == null || stamp.isAfter(bestStamp)))) {
        best = browser;
        bestStamp = stamp;
      }
    }
    return best;
  }

  // The auto choice only changes when a browser is installed or fails, so it
  // is computed once and reused for every download of the session.
  static String? _autoChoice;
  static bool _autoResolved = false;

  /// The browser "Auto" uses, or null when none can be read.
  static String? autoBrowser() {
    if (!_autoResolved) {
      _autoChoice = pickAuto(
        installed: installedBrowsers(),
        isReadable: _isReadable,
        cookieStamp: _cookieStamp,
      );
      _autoResolved = true;
    }
    return _autoChoice;
  }

  static String resolve(String? browser, {bool autoDetect = false}) {
    final trimmed = browser?.trim().toLowerCase();
    if (trimmed == null || trimmed.isEmpty || trimmed == auto) {
      return autoDetect ? (autoBrowser() ?? 'none') : defaultBrowser;
    }
    return trimmed;
  }

  // Browsers whose cookie store yt-dlp failed to read this session (Chrome and
  // Edge encrypt it so only the browser itself can open it). Retrying them on
  // every download just adds a failed yt-dlp run before the real one.
  static final Set<String> _unreadable = <String>{};

  static void markUnreadable(String browser) {
    _unreadable.add(browser.trim().toLowerCase());
    _autoResolved = false;
  }

  @visibleForTesting
  static void resetUnreadable() {
    _unreadable.clear();
    _autoResolved = false;
  }

  static List<String> ytDlpArgs(String? browser) {
    final resolved = resolve(browser, autoDetect: true);
    if (resolved == 'none' || _unreadable.contains(resolved)) {
      return const [];
    }
    return ['--cookies-from-browser', resolved];
  }
}
