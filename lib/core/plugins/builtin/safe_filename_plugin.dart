import 'dart:io';
import '../plugin_interface.dart';
import 'file_utils.dart';

/// Opt-in plugin: makes file names safe for every file system (Windows,
/// FAT/exFAT drives, network shares) so copies to other devices never fail.
class SafeFilenamePlugin extends DownloaderPlugin {
  static const maxBaseLength = 120;

  @override
  String get id => 'builtin_safe_filename';

  @override
  String get name => 'Safe file names';

  @override
  String get version => '1.0.0';

  @override
  String get description =>
      'Replace characters that break on Windows or USB drives and shorten very long names.';

  @override
  String get iconName => 'verified_user';

  @override
  bool get isBuiltIn => true;

  static final _reserved = RegExp(
    r'^(con|prn|aux|nul|com[1-9]|lpt[1-9])$',
    caseSensitive: false,
  );

  /// Pure sanitizer for a base name (no extension).
  static String sanitize(String base) {
    var safe = base
        .replaceAll(RegExp(r'[<>:"/\\|?*\x00-\x1F]'), '-')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .replaceAll(RegExp(r'^[\s.]+|[\s.]+$'), '');
    if (safe.length > maxBaseLength) {
      safe = safe.substring(0, maxBaseLength).replaceAll(RegExp(r'[\s.]+$'), '');
    }
    if (_reserved.hasMatch(safe)) safe = '$safe-';
    return safe.isEmpty ? base : safe;
  }

  @override
  Future<PluginModificationResult?> onDownloadComplete(
    PluginDownloadEvent event,
  ) async {
    final path = event.filePath;
    if (path == null) return null;
    final file = File(path);
    if (!await file.exists()) return null;
    final newPath = await renameWithSidecars(file, sanitize(splitPath(path).base));
    return newPath == null ? null : PluginModificationResult(newFilePath: newPath);
  }
}
