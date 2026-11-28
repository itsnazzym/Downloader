import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tapload/features/archive/data/datasources/tiktok_account_store.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_archive_storage.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_account.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';

TikTokArchiveCatalog _catalog(List<String> ids) {
  return TikTokArchiveCatalog.empty.copyWith(
    videos: [
      for (final id in ids)
        TikTokArchiveItem(
          id: id,
          url: 'https://www.tiktokv.com/share/video/$id/',
          date: DateTime(2026, 1, 1),
          isFavorite: true,
          isLiked: false,
        ),
    ],
  );
}

void main() {
  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('tiktok_accounts_');
  });
  tearDown(() {
    try {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    } on FileSystemException {
      // A background save may still hold a file on Windows; the OS cleans temp.
    }
  });

  String archiveDir() => p.join(dir.path, 'tiktok_archive');

  group('normalizeTikTokHandle', () {
    test('trims, strips @ and lower-cases; empty is null', () {
      expect(normalizeTikTokHandle(' @Some.User '), 'some.user');
      expect(normalizeTikTokHandle('@'), isNull);
      expect(normalizeTikTokHandle(''), isNull);
      expect(normalizeTikTokHandle(null), isNull);
    });
  });

  group('TikTokAccountStore', () {
    test('fresh install: one default active account, nothing moved', () async {
      final store = TikTokAccountStore(supportDirectory: dir);
      final registry = await store.load(defaultName: 'Mon compte');
      expect(registry.accounts, hasLength(1));
      expect(registry.accounts.single.displayName, 'Mon compte');
      expect(registry.activeId, registry.accounts.single.id);
      expect(File(p.join(archiveDir(), 'accounts.json')).existsSync(), isTrue);
    });

    test('migrates legacy catalog and backups into accounts/<id>/', () async {
      await TikTokArchiveStorage(
        supportDirectory: dir,
      ).saveCatalog(_catalog(['1', '2']));
      File(
        p.join(archiveDir(), 'tiktok_archive_catalog.json.bak-20260101000000'),
      ).writeAsStringSync('{}');

      final registry = await TikTokAccountStore(
        supportDirectory: dir,
      ).load(defaultName: 'Mon compte');
      final id = registry.accounts.single.id;

      final moved = await TikTokArchiveStorage(
        supportDirectory: dir,
        accountId: id,
      ).loadCatalog();
      expect(moved!.videos.map((v) => v.id), ['1', '2']);
      expect(
        File(p.join(archiveDir(), 'tiktok_archive_catalog.json')).existsSync(),
        isFalse,
      );
      expect(
        File(
          p.join(
            archiveDir(),
            'accounts',
            id,
            'tiktok_archive_catalog.json.bak-20260101000000',
          ),
        ).existsSync(),
        isTrue,
      );
    });

    test('migration failure keeps the legacy catalog and loads it as account '
        'legacy', () async {
      await TikTokArchiveStorage(
        supportDirectory: dir,
      ).saveCatalog(_catalog(['9']));
      // A file where the "accounts" folder must be makes the move impossible.
      File(p.join(archiveDir(), 'accounts')).writeAsStringSync('blocker');

      final registry = await TikTokAccountStore(
        supportDirectory: dir,
      ).load(defaultName: 'Mon compte');

      expect(registry.accounts.single.id, TikTokAccountStore.legacyAccountId);
      expect(
        File(p.join(archiveDir(), 'tiktok_archive_catalog.json')).existsSync(),
        isTrue,
      );
      expect(File(p.join(archiveDir(), 'accounts.json')).existsSync(), isFalse);
      final still = await TikTokArchiveStorage(
        supportDirectory: dir,
        accountId: TikTokAccountStore.legacyAccountId,
      ).loadCatalog();
      expect(still!.videos.single.id, '9');
    });

    test('a locked original after the registry is written never undoes the '
        'migration', () async {
      await TikTokArchiveStorage(
        supportDirectory: dir,
      ).saveCatalog(_catalog(['1', '2']));
      final bak = File(
        p.join(archiveDir(), 'tiktok_archive_catalog.json.bak-20260101000000'),
      )..writeAsStringSync('{}');
      // Windows refuses to delete a file another handle holds open.
      final lock = bak.openSync();
      addTearDown(lock.closeSync);

      final store = TikTokAccountStore(supportDirectory: dir);
      final registry = await store.load(defaultName: 'Mon compte');
      final id = registry.accounts.single.id;

      expect(id, isNot(TikTokAccountStore.legacyAccountId));
      final moved = await TikTokArchiveStorage(
        supportDirectory: dir,
        accountId: id,
      ).loadCatalog();
      expect(moved!.videos.map((v) => v.id), ['1', '2']);
      // The next launch reads the same account, not an empty one.
      final again = await store.load(defaultName: 'x');
      expect(again.accounts.single.id, id);
    }, skip: !Platform.isWindows);

    test('corrupt accounts.json is rebuilt from the account folders', () async {
      for (final id in ['aaa', 'bbb']) {
        await TikTokArchiveStorage(
          supportDirectory: dir,
          accountId: id,
        ).saveCatalog(_catalog([id]));
      }
      File(
        p.join(archiveDir(), 'accounts.json'),
      ).writeAsStringSync('{not json');

      final registry = await TikTokAccountStore(
        supportDirectory: dir,
      ).load(defaultName: 'Mon compte');

      expect(registry.accounts.map((a) => a.id), ['aaa', 'bbb']);
      expect(registry.accounts.map((a) => a.displayName), [
        'Mon compte',
        'Mon compte 2',
      ]);
      expect(registry.activeId, 'aaa');
    });

    test('save/load round-trip keeps handle and active id', () async {
      final store = TikTokAccountStore(supportDirectory: dir);
      final registry = TikTokAccountRegistry(
        activeId: 'b',
        accounts: const [
          TikTokArchiveAccount(id: 'a', displayName: 'Perso'),
          TikTokArchiveAccount(id: 'b', displayName: 'Pro', handle: 'pro.tv'),
        ],
      );
      await store.save(registry);
      final loaded = await store.load(defaultName: 'Mon compte');
      expect(loaded.activeId, 'b');
      expect(loaded.accounts, registry.accounts);
      expect(loaded.active.handle, 'pro.tv');
      // Written as plain JSON the user could read.
      final raw = jsonDecode(
        File(p.join(archiveDir(), 'accounts.json')).readAsStringSync(),
      );
      expect(raw['activeId'], 'b');
    });

    test('deleteAccountFiles removes the folder with its backups', () async {
      final storage = TikTokArchiveStorage(
        supportDirectory: dir,
        accountId: 'x',
      );
      await storage.saveCatalog(_catalog(['1']));
      await storage.backupCatalog();
      await TikTokAccountStore(supportDirectory: dir).deleteAccountFiles('x');
      expect(
        Directory(p.join(archiveDir(), 'accounts', 'x')).existsSync(),
        isFalse,
      );
    });
  });

  group('TikTokArchiveStorage with an account', () {
    test('save/load/backup/clear are isolated per account', () async {
      final a = TikTokArchiveStorage(supportDirectory: dir, accountId: 'a');
      final b = TikTokArchiveStorage(supportDirectory: dir, accountId: 'b');
      await a.saveCatalog(_catalog(['1']));
      await b.saveCatalog(_catalog(['2', '3']));
      expect((await a.loadCatalog())!.videos, hasLength(1));
      expect((await b.loadCatalog())!.videos, hasLength(2));

      await a.backupCatalog();
      final aFiles = Directory(
        p.join(archiveDir(), 'accounts', 'a'),
      ).listSync().map((f) => p.basename(f.path));
      expect(aFiles.where((n) => n.contains('.bak-')), hasLength(1));
      expect(
        Directory(p.join(archiveDir(), 'accounts', 'b'))
            .listSync()
            .map((f) => p.basename(f.path))
            .where((n) => n.contains('.bak-')),
        isEmpty,
      );

      await a.clearCatalog();
      expect(await a.loadCatalog(), isNull);
      expect((await b.loadCatalog())!.videos, hasLength(2));
    });

    test('loadLegacyCatalogs still finds sibling-folder catalogs', () async {
      final base = Directory.systemTemp.createTempSync('tiktok_legacy_');
      addTearDown(() => base.deleteSync(recursive: true));
      final oldDir = Directory(p.join(base.path, 'old'))..createSync();
      final currentDir = Directory(p.join(base.path, 'current'))..createSync();
      await TikTokArchiveStorage(
        supportDirectory: oldDir,
      ).saveCatalog(_catalog(['7']));

      final legacy = await TikTokArchiveStorage(
        supportDirectory: currentDir,
        accountId: 'a',
      ).loadLegacyCatalogs();

      expect(legacy.single.videos.single.id, '7');
    });
  });
}
