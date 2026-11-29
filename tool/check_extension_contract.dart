import 'dart:io';

/// Verifies extension JS contracts and that packaged copies match shared/.
///
/// Usage:
///   dart run tool/check_extension_contract.dart
Future<void> main(List<String> args) async {
  final root = Directory.current;
  var failed = false;

  void fail(String message) {
    stderr.writeln(message);
    failed = true;
  }

  final connection = File('${root.path}/extension/shared/connection.js');
  if (!connection.existsSync()) {
    fail('Missing extension/shared/connection.js');
  } else {
    final source = await connection.readAsString();
    const requiredTokens = [
      "type: 'HELLO'",
      "type: 'DOWNLOAD'",
      "type: 'PING'",
      "type: 'HEARTBEAT_COOKIES'",
      "error: 'unsupported_url'",
      "error: 'need_tweet_url'",
      "type: 'QUEUE_SNAPSHOT_REQUEST'",
      "type: 'DOWNLOAD_COMMAND'",
      "type: 'PAIR_REQUEST'",
      "'pairing_required'",
      "'PAIR_OK'",
      "error: 'pairing_pending'",
    ];
    for (final token in requiredTokens) {
      if (!source.contains(token)) {
        fail('connection.js missing expected token: $token');
      }
    }
  }

  // The hourly limit must not read as a refusal (PAIR_PAUSED reason).
  final pairing = File('${root.path}/extension/shared/pairing.js');
  if (pairing.existsSync() &&
      !(await pairing.readAsString()).contains("'rate_limited'")) {
    fail("pairing.js missing expected token: 'rate_limited'");
  }

  for (final name in [
    'url_policy.js',
    'theme.js',
    'profile_url.js',
    'feed_store.js',
    'x_actions.js',
    'x_actions_ui.js',
    'selection.js',
    'preview.js',
    'download_tracker.js',
    'badge.js',
    'pairing.js',
  ]) {
    final file = File('${root.path}/extension/shared/$name');
    if (!file.existsSync()) {
      fail('Missing extension/shared/$name');
    }
  }

  const packaged = [
    'connection.js',
    'content.js',
    'url_policy.js',
    'theme.js',
    'profile_url.js',
    'feed_store.js',
    'x_actions.js',
    'x_actions_ui.js',
    'selection.js',
    'preview.js',
    'download_tracker.js',
    'badge.js',
    'pairing.js',
    'popup.js',
    'feed_panel.js',
  ];
  for (final browser in ['chrome', 'firefox']) {
    for (final name in packaged) {
      final shared = File('${root.path}/extension/shared/$name');
      final copy = File('${root.path}/extension/$browser/$name');
      if (!shared.existsSync() || !copy.existsSync()) {
        fail('Missing $name in shared or $browser');
        continue;
      }
      if (await shared.readAsString() != await copy.readAsString()) {
        fail(
          'extension/$browser/$name is out of date. Run: dart run tool/build_extension.dart',
        );
      }
    }
  }

  // connection.js needs MDPairing: pairing.js must load before it in every packaged context.
  const loadOrder = {
    'chrome/background.js': ["importScripts('pairing.js')", "importScripts('connection.js')"],
    'chrome/offscreen.html': ['src="pairing.js"', 'src="connection.js"'],
    'firefox/manifest.json': ['"pairing.js"', '"background.js"'],
  };
  for (final entry in loadOrder.entries) {
    final file = File('${root.path}/extension/${entry.key}');
    final source = file.existsSync() ? await file.readAsString() : '';
    final first = source.indexOf(entry.value[0]);
    if (first < 0 || first > source.indexOf(entry.value[1])) {
      fail('extension/${entry.key} must load pairing.js before the connection client');
    }
  }

  for (final browser in ['chrome', 'firefox']) {
    for (final size in [16, 32, 48, 96, 128]) {
      final shared = File('${root.path}/extension/shared/icons/icon$size.png');
      final copy = File('${root.path}/extension/$browser/icons/icon$size.png');
      if (!shared.existsSync() || !copy.existsSync()) {
        fail('Missing icon$size.png in shared or $browser');
        continue;
      }
      final a = await shared.readAsBytes();
      final b = await copy.readAsBytes();
      var same = a.length == b.length;
      for (var i = 0; same && i < a.length; i++) {
        same = a[i] == b[i];
      }
      if (!same) {
        fail(
          'extension/$browser/icons/icon$size.png is out of date. Run: dart run tool/build_extension.dart',
        );
      }
    }
  }

  if (failed) {
    exitCode = 1;
    return;
  }
  stdout.writeln('Extension contract and packaged copies OK');
}
