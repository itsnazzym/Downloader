import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../plugin_interface.dart';
import 'file_utils.dart';

/// Built-in plugin: files finished downloads into folders using the user's
/// rules, then (optionally) a few built-in pattern checks. Fully offline.
class SmartOrganizerPlugin extends DownloaderPlugin {
  static const String _rulesKey = 'smart_organizer_rules';
  static const String _smartGuessKey = 'smart_organizer_smart_guess';

  static List<OrganizationRule> get defaultPresets => [
    OrganizationRule(
      id: 'preset_music',
      name: 'Musique & Audio',
      pattern: r'(official audio|lyrics|feat\.|prod\.|remix|\.mp3|\.flac|\.wav|\.m4a)',
      isRegex: true,
      targetFolder: 'Musique',
      active: true,
    ),
    OrganizationRule(
      id: 'preset_series',
      name: 'Séries TV (SxxExx)',
      pattern: r'(s\d{1,2}e\d{1,2}|season\s*\d+|episode\s*\d+)',
      isRegex: true,
      targetFolder: 'Séries',
      active: true,
    ),
    OrganizationRule(
      id: 'preset_tutorials',
      name: 'Tutoriels & Guides',
      pattern: r'(tuto|tutorial|course|formation|how to|guide)',
      isRegex: true,
      targetFolder: 'Tutoriels',
      active: true,
    ),
    OrganizationRule(
      id: 'preset_platforms_yt',
      name: 'YouTube',
      pattern: r'(youtube|youtu\.be)',
      isRegex: true,
      targetFolder: 'YouTube',
      active: false,
    ),
    OrganizationRule(
      id: 'preset_platforms_x',
      name: 'X / Twitter',
      pattern: r'(twitter|x\.com)',
      isRegex: true,
      targetFolder: 'Twitter',
      active: false,
    ),
    OrganizationRule(
      id: 'preset_platforms_twitch',
      name: 'Twitch',
      pattern: r'(twitch\.tv)',
      isRegex: true,
      targetFolder: 'Twitch',
      active: false,
    ),
  ];

  @override
  String get id => 'builtin_smart_organizer';

  @override
  String get name => 'Smart Organizer';

  @override
  String get version => '1.1.0';

  @override
  String get description =>
      'Automatically organizes downloaded files into folders based on your rules and simple built-in patterns.';

  @override
  String get iconName => 'folder_special';

  @override
  bool get isBuiltIn => true;

  @override
  Future<PluginModificationResult?> onDownloadComplete(
    PluginDownloadEvent event,
  ) async {
    if (event.filePath == null) return null;
    return organizeFile(File(event.filePath!), title: event.title);
  }

  /// Files [file] using the user's rules, then the built-in patterns when
  /// enabled. Returns the result if moved, or null if no action was taken.
  Future<PluginModificationResult?> organizeFile(
    File file, {
    String? title,
  }) async {
    if (!await file.exists()) return null;

    final prefs = await SharedPreferences.getInstance();
    final rules = <OrganizationRule>[];
    for (final raw in prefs.getStringList(_rulesKey) ?? const <String>[]) {
      try {
        final rule = OrganizationRule.fromJson(jsonDecode(raw));
        if (rule.active) rules.add(rule);
      } catch (_) {
        // A corrupt stored rule must not disable every other rule.
      }
    }

    final fileName = file.uri.pathSegments.last;
    final effectiveTitle = title ?? fileName;

    for (final rule in rules) {
      if (rule.targetFolder.trim().isEmpty) continue;
      if (matches(rule, effectiveTitle, fileName)) {
        return _moveInto(file, rule.targetFolder);
      }
    }

    if (prefs.getBool(_smartGuessKey) ?? false) {
      final category = guessCategory(effectiveTitle);
      if (category != null) return _moveInto(file, category);
    }
    return null;
  }

  @visibleForTesting
  static bool matches(OrganizationRule rule, String title, String fileName) {
    try {
      if (rule.isRegex) {
        final regex = RegExp(rule.pattern, caseSensitive: false);
        return regex.hasMatch(title) || regex.hasMatch(fileName);
      }
      final needle = rule.pattern.toLowerCase();
      if (needle.isEmpty) return false;
      return title.toLowerCase().contains(needle) ||
          fileName.toLowerCase().contains(needle);
    } on FormatException {
      debugPrint('[SmartOrganizer] Invalid regex: ${rule.pattern}');
      return false;
    }
  }

  /// Built-in pattern check. Folder names match the shipped presets.
  @visibleForTesting
  static String? guessCategory(String title) {
    final lower = title.toLowerCase();
    if (RegExp(r's\d{1,2}e\d{1,2}', caseSensitive: false).hasMatch(title)) {
      return 'Séries';
    }
    if (RegExp(
      r'official (?:music )?video|official audio|lyrics|\bfeat\.|\bft\.|music video',
    ).hasMatch(lower)) {
      return 'Musique';
    }
    if (RegExp(
      r'tutorial|tuto\b|how to|crash course|lesson|formation|course',
    ).hasMatch(lower)) {
      return 'Tutoriels';
    }
    return null;
  }

  /// A relative [target] is a sub-folder of the file's own download folder,
  /// never of the process working directory. An absolute one is used as is.
  Future<PluginModificationResult?> _moveInto(File file, String target) async {
    final parts = splitPath(file.path);
    final trimmed = target.trim();
    final isAbsolute = RegExp(r'^([a-zA-Z]:)?[\\/]').hasMatch(trimmed);
    final targetDir = isAbsolute ? trimmed : joinPath(parts.dir, trimmed);

    // Already there (re-running on an organized folder): nothing to do.
    // For a relative target the file may already sit in a folder of that
    // name, which would otherwise nest it as Musique/Musique.
    if (_sameDir(parts.dir, targetDir)) return null;
    if (!isAbsolute && _sameDir(splitPath(parts.dir).base, trimmed)) {
      return null;
    }

    try {
      final newPath = await uniquePath(targetDir, parts.base, parts.ext);
      await moveWithSidecars(file, newPath);
      debugPrint('[SmartOrganizer] Moved to: $newPath');
      return PluginModificationResult(newFilePath: newPath);
    } catch (e) {
      debugPrint('[SmartOrganizer] Failed to move file: $e');
      return null;
    }
  }

  static bool _sameDir(String a, String b) {
    String norm(String p) => p
        .replaceAll('\\', '/')
        .replaceAll(RegExp(r'/+$'), '')
        .toLowerCase();
    return norm(a) == norm(b);
  }
}

class OrganizationRule {
  final String id;
  final String name;
  final String pattern;
  final bool isRegex;
  final String targetFolder;
  final bool active;

  OrganizationRule({
    required this.id,
    required this.name,
    required this.pattern,
    required this.isRegex,
    required this.targetFolder,
    required this.active,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'pattern': pattern,
    'isRegex': isRegex,
    'targetFolder': targetFolder,
    'active': active,
  };

  factory OrganizationRule.fromJson(Map<String, dynamic> json) =>
      OrganizationRule(
        id: json['id'] ?? const Uuid().v4(),
        name: json['name'] ?? 'Rule',
        pattern: json['pattern'] ?? '',
        isRegex: json['isRegex'] ?? false,
        targetFolder: json['targetFolder'] ?? '',
        active: json['active'] ?? true,
      );
}
