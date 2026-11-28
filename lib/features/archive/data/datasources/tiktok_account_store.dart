import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../../../core/logger/logger_service.dart';
import '../../domain/entities/tiktok_archive_account.dart';
import 'tiktok_archive_storage.dart';

/// Registry of TikTok archive accounts (`tiktok_archive/accounts.json`) and the
/// one-time move of the pre-accounts catalog into the first account.
class TikTokAccountStore {
  /// [supportDirectory] replaces the platform app-data folder (tests).
  TikTokAccountStore({Directory? supportDirectory})
    : _supportDirectory = supportDirectory;

  final Directory? _supportDirectory;

  /// Single account that keeps reading the pre-accounts root catalog when the
  /// migration could not run.
  static const String legacyAccountId = TikTokArchiveStorage.legacyAccountId;

  static const _registryName = 'accounts.json';
  static const _catalogName = 'tiktok_archive_catalog.json';

  static final _random = Random();

  /// A new random account id.
  static String newId() =>
      '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '${_random.nextInt(1 << 32).toRadixString(36)}';

  Future<Directory> _archiveDir() async {
    final base = _supportDirectory ?? await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'tiktok_archive'));
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  /// Reads the registry. A missing or corrupt file is rebuilt from the account
  /// folders; the pre-accounts catalog is moved into a first account; failing
  /// that, a fresh default account is created. Never throws for a damaged
  /// registry and never loses the catalog: if the move fails, the old file
  /// stays where it was and the single [legacyAccountId] account reads it.
  Future<TikTokAccountRegistry> load({required String defaultName}) async {
    final archive = await _archiveDir();
    final registryFile = File(p.join(archive.path, _registryName));
    if (registryFile.existsSync()) {
      try {
        return TikTokAccountRegistry.fromJson(
          Map<String, dynamic>.from(
            jsonDecode(registryFile.readAsStringSync()) as Map,
          ),
        );
      } catch (e) {
        LoggerService.w('TikTok accounts registry unreadable, rebuilding: $e');
      }
    }

    final rebuilt = _rebuildFromFolders(archive, defaultName);
    if (rebuilt != null) {
      await save(rebuilt);
      return rebuilt;
    }

    if (File(p.join(archive.path, _catalogName)).existsSync()) {
      try {
        final migrated = await _migrateLegacy(archive, defaultName);
        return migrated;
      } catch (e) {
        LoggerService.w(
          'Could not move the TikTok catalog into an account, keeping it '
          'where it is: $e',
        );
        return TikTokAccountRegistry(
          activeId: legacyAccountId,
          recoveryAccountId: legacyAccountId,
          accounts: [
            TikTokArchiveAccount(
              id: legacyAccountId,
              displayName: defaultName,
            ),
          ],
        );
      }
    }

    final id = newId();
    final registry = TikTokAccountRegistry(
      activeId: id,
      recoveryAccountId: id,
      accounts: [TikTokArchiveAccount(id: id, displayName: defaultName)],
    );
    await save(registry);
    return registry;
  }

  Future<void> save(TikTokAccountRegistry registry) async {
    final archive = await _archiveDir();
    final target = File(p.join(archive.path, _registryName));
    final temp = File('${target.path}.tmp');
    temp.writeAsStringSync(jsonEncode(registry.toJson()), flush: true);
    temp.renameSync(target.path);
  }

  /// Permanently removes an account's catalog and its backups.
  Future<void> deleteAccountFiles(String accountId) async {
    final archive = await _archiveDir();
    final dir = Directory(p.join(archive.path, 'accounts', accountId));
    if (dir.existsSync()) dir.deleteSync(recursive: true);
  }

  TikTokAccountRegistry? _rebuildFromFolders(
    Directory archive,
    String defaultName,
  ) {
    final accountsDir = Directory(p.join(archive.path, 'accounts'));
    if (!accountsDir.existsSync()) return null;
    final ids =
        accountsDir
            .listSync()
            .whereType<Directory>()
            .map((d) => p.basename(d.path))
            .toList()
          ..sort();
    if (ids.isEmpty) return null;
    return TikTokAccountRegistry(
      activeId: ids.first,
      recoveryAccountId: ids.first,
      accounts: [
        for (var i = 0; i < ids.length; i++)
          TikTokArchiveAccount(
            id: ids[i],
            displayName: i == 0 ? defaultName : '$defaultName ${i + 1}',
          ),
      ],
    );
  }

  /// Copies the root catalog and its `.bak-*` files into a new account, checks
  /// the copy parses, writes the registry, and only then removes the originals.
  Future<TikTokAccountRegistry> _migrateLegacy(
    Directory archive,
    String defaultName,
  ) async {
    final id = newId();
    final dest = Directory(p.join(archive.path, 'accounts', id));
    final originals = <File>[];
    final TikTokAccountRegistry registry;
    try {
      dest.createSync(recursive: true);
      originals.addAll(
        archive
            .listSync()
            .whereType<File>()
            .where((f) => p.basename(f.path).startsWith(_catalogName)),
      );
      for (final file in originals) {
        file.copySync(p.join(dest.path, p.basename(file.path)));
      }
      jsonDecode(File(p.join(dest.path, _catalogName)).readAsStringSync());
      registry = TikTokAccountRegistry(
        activeId: id,
        recoveryAccountId: id,
        accounts: [TikTokArchiveAccount(id: id, displayName: defaultName)],
      );
      await save(registry);
    } catch (_) {
      if (dest.existsSync()) dest.deleteSync(recursive: true);
      rethrow;
    }
    // The registry now points at the copy: from here the migration is never
    // undone. A locked original (antivirus, indexer) stays behind, unread.
    for (final file in originals) {
      try {
        file.deleteSync();
      } catch (e) {
        LoggerService.w('Could not remove the old TikTok catalog file: $e');
      }
    }
    return registry;
  }
}
