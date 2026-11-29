import 'dart:io';
import 'package:flutter/foundation.dart';
import '../plugin_interface.dart';
import 'file_utils.dart';

/// Built-in plugin: cleans junk out of downloaded file names.
///
/// Removes resolution tags, video ids, "(Official Video)"-style labels and
/// trailing hashtags, then renames the file and its sidecars.
class AutoRenamePlugin extends DownloaderPlugin {
  @override
  String get id => 'builtin_auto_rename';

  @override
  String get name => 'Auto Rename';

  @override
  String get version => '1.1.0';

  @override
  String get description =>
      'Automatically clean up downloaded filenames by removing resolution tags, IDs, and excessive punctuation.';

  @override
  String get iconName => 'drive_file_rename_outline';

  @override
  bool get isBuiltIn => true;

  // [1080p], (720p60), [4K], [HD], (UHD)
  static final _quality = RegExp(
    r'[\[\(]\s*(?:\d{3,4}p\d*|[248]k|hd|fhd|uhd|hdr)\s*[\]\)]',
    caseSensitive: false,
  );

  // [Official Video], (Lyrics), [Audio] ... a closed list, never a free word.
  static final _label = RegExp(
    r'[\[\(]\s*(?:official\s+)?(?:music\s+|lyric\s+|lyrics\s+|audio\s+|hd\s+)*'
    r'(?:video|audio|lyrics?|clip|visuali[sz]er|clip officiel)\s*[\]\)]',
    caseSensitive: false,
  );

  // A bracketed 11-char id. It is removed only when it appears in the
  // download URL, or contains a digit, "-" or "_" (words like [LiveSession]
  // or (Performance) never do). A letters-only id absent from the URL is kept.
  static final _idCandidate = RegExp(r'[\[\(]([A-Za-z0-9_-]{11})[\]\)]');

  static bool _looksLikeId(String token, String? url) =>
      (url != null && url.contains(token)) ||
      RegExp(r'[\d_-]').hasMatch(token);

  /// Pure name cleaner (no file access). Returns the base name unchanged when
  /// there is nothing to clean or when cleaning would leave it empty.
  static String cleanName(String baseName, {String? url}) {
    var cleaned = baseName
        .replaceAll(_quality, ' ')
        .replaceAll(_label, ' ')
        .replaceAllMapped(
          _idCandidate,
          (m) => _looksLikeId(m.group(1)!, url) ? ' ' : m.group(0)!,
        )
        // trailing hashtags: "Title #shorts #fyp"
        .replaceAll(RegExp(r'(\s+#\w+)+\s*$'), '');

    // "my_video_title" -> "my video title" (only when no spaces are used)
    if (!cleaned.contains(' ') && cleaned.contains('_')) {
      cleaned = cleaned.replaceAll('_', ' ');
    }
    cleaned = cleaned
        .replaceAll(RegExp(r'[-_]{2,}'), ' ')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .replaceAll(RegExp(r'^[-_.\s]+|[-_.\s]+$'), '');

    return cleaned.isEmpty ? baseName : cleaned;
  }

  @override
  Future<PluginModificationResult?> onDownloadComplete(
    PluginDownloadEvent event,
  ) async {
    final path = event.filePath;
    if (path == null) return null;
    final file = File(path);
    if (!await file.exists()) return null;

    try {
      final newPath = await renameWithSidecars(
        file,
        cleanName(splitPath(path).base, url: event.url),
      );
      if (newPath == null) return null;
      debugPrint('[AutoRename] $path -> $newPath');
      return PluginModificationResult(newFilePath: newPath);
    } catch (e) {
      debugPrint('[AutoRename] Failed to rename: $e');
      return null;
    }
  }
}
