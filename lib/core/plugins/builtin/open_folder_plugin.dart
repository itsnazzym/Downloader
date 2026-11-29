import 'dart:io';
import 'package:flutter/foundation.dart';
import '../plugin_interface.dart';

/// Opt-in desktop plugin: reveals each finished file in Windows Explorer.
class OpenFolderPlugin extends DownloaderPlugin {
  @override
  String get id => 'builtin_open_folder';

  @override
  String get name => 'Reveal in folder';

  @override
  String get version => '1.0.0';

  @override
  String get description =>
      'Show each finished download in the file explorer.';

  @override
  String get iconName => 'folder_open';

  @override
  bool get isBuiltIn => true;

  @override
  Future<PluginModificationResult?> onDownloadComplete(
    PluginDownloadEvent event,
  ) async {
    final path = event.filePath;
    if (path == null || !Platform.isWindows) return null;
    if (!await File(path).exists()) return null;
    try {
      // `/select,<path>` must be a single argument.
      await Process.start('explorer.exe', ['/select,$path']);
    } catch (e) {
      debugPrint('[OpenFolder] $e');
    }
    return null;
  }
}
