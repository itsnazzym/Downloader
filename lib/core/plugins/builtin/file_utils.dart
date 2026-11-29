import 'dart:io';

/// A file path split into directory, base name and extension.
class SplitPath {
  const SplitPath(this.dir, this.base, this.ext);

  final String dir;
  final String base;

  /// Extension including the leading dot, or empty.
  final String ext;
}

SplitPath splitPath(String path) {
  final sep = path.lastIndexOf(RegExp(r'[\\/]'));
  final dir = sep == -1 ? '' : path.substring(0, sep);
  final name = path.substring(sep + 1);
  final dot = name.lastIndexOf('.');
  // A leading dot (".hidden") is part of the name, not an extension.
  if (dot <= 0) return SplitPath(dir, name, '');
  return SplitPath(dir, name.substring(0, dot), name.substring(dot));
}

String joinPath(String dir, String name) =>
    dir.isEmpty ? name : '$dir${Platform.pathSeparator}$name';

const _mediaExtensions = {
  'mp4', 'mkv', 'webm', 'mov', 'avi', 'flv', 'm4v', //
  'mp3', 'm4a', 'opus', 'ogg', 'wav', 'flac', 'aac',
};

bool _samePath(String a, String b) =>
    Platform.isWindows ? a.toLowerCase() == b.toLowerCase() : a == b;

/// First free `<dir>/<base><ext>`, then `<base> (1)<ext>`, `(2)`...
/// [except] is the file being renamed: it never counts as a collision with
/// itself (matters for case-only renames on Windows).
Future<String> uniquePath(
  String dir,
  String base,
  String ext, {
  String? except,
}) async {
  var candidate = joinPath(dir, '$base$ext');
  var counter = 1;
  while (await File(candidate).exists() &&
      !(except != null && _samePath(candidate, except))) {
    candidate = joinPath(dir, '$base ($counter)$ext');
    counter++;
  }
  return candidate;
}

/// Files next to [main] that share its base name (thumbnail, subtitles,
/// info json). Matches on `<base>.` so `video 10.mp4` is not a sidecar of
/// `video.mp4`, and other media files are never treated as sidecars.
Future<List<File>> findSidecars(File main) async {
  final parts = splitPath(main.path);
  if (parts.dir.isEmpty) return const [];
  final prefix = '${parts.base}.';
  final found = <File>[];
  await for (final entity in Directory(parts.dir).list(followLinks: false)) {
    if (entity is! File || _samePath(entity.path, main.path)) continue;
    final name = splitPath(entity.path);
    final fullName = '${name.base}${name.ext}';
    if (!fullName.startsWith(prefix)) continue;
    final rest = fullName.substring(prefix.length).toLowerCase();
    if (_mediaExtensions.contains(rest)) continue;
    found.add(entity);
  }
  return found;
}

Future<void> _move(File source, String target) async {
  try {
    await source.rename(target);
  } on FileSystemException {
    // rename() fails across drives on Windows: copy then delete.
    await source.copy(target);
    await source.delete();
  }
}

/// Moves [main] to [newPath] and carries its sidecars along, keeping the
/// part of each sidecar name that follows the base (`.en.vtt`, `.jpg`...).
/// The main file moves first so a failure never strands the sidecars.
Future<String> moveWithSidecars(File main, String newPath) async {
  final sidecars = await findSidecars(main);
  final oldBase = splitPath(main.path).base;
  final target = splitPath(newPath);
  await Directory(target.dir).create(recursive: true);
  await _move(main, newPath);
  for (final sidecar in sidecars) {
    final old = splitPath(sidecar.path);
    final suffix = '${old.base}${old.ext}'.substring(oldBase.length);
    try {
      await _move(sidecar, joinPath(target.dir, '${target.base}$suffix'));
    } catch (_) {
      // A sidecar that cannot follow is not worth failing the download.
    }
  }
  return newPath;
}

/// Renames [main] inside its folder to [newBase] (+ original extension).
/// Returns the new path, or null when the name would not change.
Future<String?> renameWithSidecars(File main, String newBase) async {
  final parts = splitPath(main.path);
  if (newBase.isEmpty || newBase == parts.base) return null;
  final target = await uniquePath(
    parts.dir,
    newBase,
    parts.ext,
    except: main.path,
  );
  return moveWithSidecars(main, target);
}
