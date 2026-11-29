import 'dart:io';
import '../plugin_interface.dart';
import 'file_utils.dart';

/// Opt-in plugin: prefixes the download date (`2026-11-29 Title.mp4`) so
/// folders sort chronologically.
class DatePrefixPlugin extends DownloaderPlugin {
  @override
  String get id => 'builtin_date_prefix';

  @override
  String get name => 'Date prefix';

  @override
  String get version => '1.0.0';

  @override
  String get description =>
      'Start each file name with the download date so folders sort by date.';

  @override
  String get iconName => 'event';

  @override
  bool get isBuiltIn => true;

  static final _alreadyDated = RegExp(r'^\d{4}-\d{2}-\d{2}\b');

  static String prefixed(String base, DateTime date) {
    if (_alreadyDated.hasMatch(base)) return base;
    String two(int v) => v.toString().padLeft(2, '0');
    return '${date.year}-${two(date.month)}-${two(date.day)} $base';
  }

  @override
  Future<PluginModificationResult?> onDownloadComplete(
    PluginDownloadEvent event,
  ) async {
    final path = event.filePath;
    if (path == null) return null;
    final file = File(path);
    if (!await file.exists()) return null;
    final newPath = await renameWithSidecars(
      file,
      prefixed(splitPath(path).base, DateTime.now()),
    );
    return newPath == null ? null : PluginModificationResult(newFilePath: newPath);
  }
}
