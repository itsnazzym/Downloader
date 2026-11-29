import 'dart:io';
import '../plugin_interface.dart';
import 'file_utils.dart';

/// Opt-in plugin: deletes the thumbnail, `.info.json` and `.description`
/// leftovers that sit next to a finished media file. Subtitles are kept.
class SidecarCleanupPlugin extends DownloaderPlugin {
  @override
  String get id => 'builtin_sidecar_cleanup';

  @override
  String get name => 'Sidecar cleanup';

  @override
  String get version => '1.0.0';

  @override
  String get description =>
      'Delete leftover thumbnails and metadata files next to finished downloads.';

  @override
  String get iconName => 'cleaning_services';

  @override
  bool get isBuiltIn => true;

  static const _mediaExt = {
    '.mp4', '.mkv', '.webm', '.mov', '.m4v', '.avi', //
    '.mp3', '.m4a', '.opus', '.ogg', '.wav', '.flac', '.aac',
  };
  static const _junk = {'.jpg', '.jpeg', '.png', '.webp', '.info.json', '.description'};

  @override
  Future<PluginModificationResult?> onDownloadComplete(
    PluginDownloadEvent event,
  ) async {
    final path = event.filePath;
    if (path == null) return null;
    final file = File(path);
    // Never touch the file itself, and only act on real media files so an
    // image download is not mistaken for a thumbnail owner.
    if (!_mediaExt.contains(splitPath(path).ext.toLowerCase())) return null;
    if (!await file.exists()) return null;

    final base = splitPath(path).base;
    for (final sidecar in await findSidecars(file)) {
      final name = splitPath(sidecar.path);
      final rest = '${name.base}${name.ext}'.substring(base.length).toLowerCase();
      if (_junk.contains(rest)) {
        try {
          await sidecar.delete();
        } catch (_) {}
      }
    }
    return null;
  }
}
