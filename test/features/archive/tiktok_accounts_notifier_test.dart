import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_account_store.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_archive_storage.dart';
import 'package:tapload/features/archive/data/repositories/tiktok_archive_repository_impl.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_account.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:tapload/features/archive/domain/repositories/i_tiktok_archive_repository.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_video_cache_provider.dart';
import 'package:tapload/showcase/showcase_mode.dart';

TikTokArchiveCatalog _catalog(List<String> ids, {String collection = 'Tech'}) {
  return TikTokArchiveCatalog.empty.copyWith(
    videos: [
      for (final id in ids)
        TikTokArchiveItem(
          id: id,
          url: 'https://www.tiktokv.com/share/video/$id/',
          date: DateTime(2026, 1, 1),
          isFavorite: true,
          isLiked: false,
          collectionName: collection,
        ),
    ],
    collections: [TikTokCollectionItem(name: collection, videoCount: ids.length)],
    totalFavorites: ids.length,
  );
}

class _ThrowingStore extends TikTokAccountStore {
  _ThrowingStore() : super();
  int loads = 0;

  @override
  Future<TikTokAccountRegistry> load({required String defaultName}) async {
    loads++;
    throw const FileSystemException('registry unavailable');
  }
}

class _MemoryRepository implements ITikTokArchiveRepository {
  _MemoryRepository(this.cached);
  TikTokArchiveCatalog? cached;
  @override
  Future<TikTokArchiveCatalog?> getCachedCatalog() async => cached;
  @override
  Future<TikTokArchiveCatalog> importFromFile(String filePath) async =>
      cached ?? TikTokArchiveCatalog.empty;
  @override
  Future<void> saveCatalog(TikTokArchiveCatalog catalog) async =>
      cached = catalog;
  @override
  Future<void> clearCatalog() async => cached = null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUp(() async {
    // Alone in its own parent: the old-install recovery scans sibling folders
    // and must not find another test's catalog.
    dir = Directory(
      '${Directory.systemTemp.createTempSync('tiktok_notifier_').path}/current',
    )..createSync();
    SharedPreferences.setMockInitialValues({'locale': 'fr'});
    initPrefs(await SharedPreferences.getInstance());
  });
  tearDown(() {
    try {
      if (dir.parent.existsSync()) dir.parent.deleteSync(recursive: true);
    } on FileSystemException {
      // A background save may still hold a file on Windows; the OS cleans temp.
    }
  });

  ProviderContainer container({
    ITikTokArchiveRepository? repository,
    TikTokAccountStore? store,
    bool showcase = false,
    bool autoDispose = true,
    String? discoveryPath,
  }) {
    final c = ProviderContainer(
      overrides: [
        tikTokArchiveRepositoryProvider.overrideWithValue(
          repository ??
              TikTokArchiveRepositoryImpl(
                storage: TikTokArchiveStorage(supportDirectory: dir),
              ),
        ),
        tikTokAccountStoreProvider.overrideWithValue(
          store ?? TikTokAccountStore(supportDirectory: dir),
        ),
        showcaseModeProvider.overrideWithValue(showcase),
        // Never the real Downloads export of the machine running the tests.
        tikTokAutoDiscoveryPathProvider.overrideWithValue(discoveryPath),
        tiktokVideoCacheServiceProvider.overrideWith((ref) {
          final service = TikTokVideoCacheService(
            cacheDirectory: Directory.systemTemp,
          );
          ref.onDispose(service.dispose);
          return service;
        }),
      ],
    );
    if (autoDispose) addTearDown(c.dispose);
    return c;
  }

  Future<TikTokArchiveNotifier> started(ProviderContainer c) async {
    final notifier = c.read(tikTokArchiveProvider.notifier);
    await notifier.initialized;
    return notifier;
  }

  String writeDiscoverable() {
    final file = File('${dir.path}/discovered.json')
      ..writeAsStringSync(
        '{"Likes and Favorites": {"Favorite Videos": {"FavoriteVideoList": ['
        '{"Date": "2026-01-01 10:00:00", '
        '"Link": "https://www.tiktokv.com/share/video/7777/"}]}}}',
      );
    return file.path;
  }

  test('startup discovery imports into a lone account that has no videos',
      () async {
    final c = container(discoveryPath: writeDiscoverable());
    await started(c);
    expect(
      c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      ['7777'],
    );
  });

  test('startup discovery never merges into an account that already has '
      'videos', () async {
    await TikTokArchiveStorage(supportDirectory: dir).saveCatalog(
      _catalog(['0']).copyWith(collections: const []),
    );
    final c = container(discoveryPath: writeDiscoverable());
    await started(c);
    expect(
      c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      ['0'],
    );
  });

  test('a notifier disposed while it starts up finishes without error',
      () async {
    final c = container(autoDispose: false);
    final notifier = c.read(tikTokArchiveProvider.notifier);
    c.dispose();
    await notifier.initialized;
  });

  test('loads the migrated account catalog into state.catalog', () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1', '2']));
    final c = container();
    await started(c);
    final state = c.read(tikTokArchiveProvider);

    expect(state.accounts, hasLength(1));
    expect(state.accounts.single.displayName, 'Mon compte');
    expect(state.activeAccountId, state.accounts.single.id);
    expect(state.catalog!.videos.map((v) => v.id), ['1', '2']);
  });

  test('createAccount then switchAccount isolates catalogs, resets filter and '
      'selection, and persists the active id', () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1']));
    final c = container();
    final notifier = await started(c);
    final firstId = c.read(tikTokArchiveProvider).activeAccountId!;

    expect(await notifier.createAccount('Pro'), AccountEditResult.ok);
    final proId = c.read(tikTokArchiveProvider).activeAccountId!;
    expect(proId, isNot(firstId));
    expect(c.read(tikTokArchiveProvider).catalog!.videos, isEmpty);
    expect(c.read(tikTokArchiveProvider).accounts.map((a) => a.displayName), [
      'Mon compte',
      'Pro',
    ]);

    await TikTokArchiveStorage(
      supportDirectory: dir,
      accountId: proId,
    ).saveCatalog(_catalog(['7', '8']));
    notifier.setSearchQuery('abc');
    notifier.toggleSelection('7');
    await notifier.switchAccount(firstId);

    final state = c.read(tikTokArchiveProvider);
    expect(state.catalog!.videos.map((v) => v.id), ['1']);
    expect(state.filter.searchQuery, isEmpty);
    expect(state.selectedIds, isEmpty);
    final persisted = await TikTokAccountStore(
      supportDirectory: dir,
    ).load(defaultName: 'x');
    expect(persisted.activeId, firstId);
  });

  test('a new account never inherits the pre-accounts catalog', () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['0']));
    final c = container();
    final notifier = await started(c);
    await notifier.createAccount('Pro');
    // Reopening must not recover legacy data into the new account either.
    final c2 = container();
    await started(c2);
    final state = c2.read(tikTokArchiveProvider);
    expect(state.accounts, hasLength(2));
    // Pro was the active account when the app closed: it shows no videos.
    expect(state.activeAccount!.displayName, 'Pro');
    expect(state.hasCatalog, isFalse);
  });

  test('renameAccount refuses empty and duplicate names, persists the rest',
      () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['0']));
    final c = container();
    final notifier = await started(c);
    final firstId = c.read(tikTokArchiveProvider).activeAccountId!;
    await notifier.createAccount('Pro');

    expect(await notifier.renameAccount(firstId, '  '), AccountEditResult.emptyName);
    expect(
      await notifier.renameAccount(firstId, 'pro'),
      AccountEditResult.duplicateName,
    );
    expect(await notifier.renameAccount('nope', 'X'), AccountEditResult.unknown);
    expect(await notifier.renameAccount(firstId, ' Perso '), AccountEditResult.ok);

    final persisted = await TikTokAccountStore(
      supportDirectory: dir,
    ).load(defaultName: 'x');
    expect(persisted.accounts.first.displayName, 'Perso');
  });

  test('deleting the migrated account never makes another one inherit the '
      'old install', () async {
    final base = Directory.systemTemp.createTempSync('tiktok_recover_');
    addTearDown(() {
      try {
        base.deleteSync(recursive: true);
      } on FileSystemException {
        // A background save may still hold a file on Windows.
      }
    });
    final old = Directory('${base.path}/old')..createSync();
    dir = Directory('${base.path}/current')..createSync();
    await TikTokArchiveStorage(supportDirectory: old).saveCatalog(
      _catalog(['L1', 'L2']),
    );
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['0']));

    final c = container();
    final notifier = await started(c);
    final migratedId = c.read(tikTokArchiveProvider).activeAccountId!;
    await notifier.createAccount('Pro');
    await notifier.deleteAccount(migratedId);
    c.dispose();

    final reopened = container();
    await started(reopened);
    final state = reopened.read(tikTokArchiveProvider);
    expect(state.activeAccount!.displayName, 'Pro');
    expect(state.hasCatalog, isFalse);
  });

  test('forgetHandle clears the handle and persists it', () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['0']));
    final c = container();
    final notifier = await started(c);
    await notifier.createAccount('Pro', handle: 'pro.tv');
    final proId = c.read(tikTokArchiveProvider).activeAccountId!;
    expect(c.read(tikTokArchiveProvider).activeAccount!.handle, 'pro.tv');

    expect(await notifier.forgetHandle(proId), AccountEditResult.ok);
    expect(c.read(tikTokArchiveProvider).activeAccount!.handle, isNull);
    final persisted = await TikTokAccountStore(
      supportDirectory: dir,
    ).load(defaultName: 'x');
    expect(persisted.accounts.firstWhere((a) => a.id == proId).handle, isNull);
    expect(await notifier.forgetHandle('nope'), AccountEditResult.unknown);
  });

  test('deleteAccount refuses the last account; deleting the active one '
      'activates another and removes its folder', () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['0']));
    final c = container();
    final notifier = await started(c);
    final firstId = c.read(tikTokArchiveProvider).activeAccountId!;
    expect(await notifier.deleteAccount(firstId), AccountEditResult.lastAccount);

    await notifier.createAccount('Pro');
    final proId = c.read(tikTokArchiveProvider).activeAccountId!;
    await TikTokArchiveStorage(
      supportDirectory: dir,
      accountId: proId,
    ).saveCatalog(_catalog(['5']));

    expect(await notifier.deleteAccount(proId), AccountEditResult.ok);
    final state = c.read(tikTokArchiveProvider);
    expect(state.accounts.map((a) => a.id), [firstId]);
    expect(state.activeAccountId, firstId);
    expect(
      Directory('${dir.path}/tiktok_archive/accounts/$proId').existsSync(),
      isFalse,
    );
  });

  test('a commit aimed at an inactive account is saved there and leaves the '
      'displayed catalog alone', () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1']));
    final c = container();
    final notifier = await started(c);
    final firstId = c.read(tikTokArchiveProvider).activeAccountId!;
    await notifier.createAccount('Pro');
    final proId = c.read(tikTokArchiveProvider).activeAccountId!;
    await notifier.switchAccount(firstId);

    await notifier.debugCommitCatalog(proId, _catalog(['9']));

    expect(
      c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      ['1'],
    );
    final saved = await TikTokArchiveStorage(
      supportDirectory: dir,
      accountId: proId,
    ).loadCatalog();
    expect(saved!.videos.single.id, '9');

    await notifier.debugCommitCatalog(firstId, _catalog(['2']));
    expect(
      c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      ['2'],
    );
  });

  test('when the registry cannot load, one in-memory account reads the '
      'repository and management is unavailable', () async {
    final repo = _MemoryRepository(_catalog(['3']));
    final c = container(repository: repo, store: _ThrowingStore());
    final notifier = await started(c);
    final state = c.read(tikTokArchiveProvider);

    expect(state.accounts.single.id, TikTokAccountStore.legacyAccountId);
    expect(state.catalog!.videos.single.id, '3');
    expect(await notifier.createAccount('Pro'), AccountEditResult.unavailable);
  });

  test('showcase mode shows one fake account without touching the store',
      () async {
    final store = _ThrowingStore();
    final c = container(store: store, showcase: true);
    final notifier = await started(c);

    expect(c.read(tikTokArchiveProvider).accounts, hasLength(1));
    expect(store.loads, 0);
    expect(await notifier.createAccount('Pro'), AccountEditResult.unavailable);
  });

  test('clearCatalog empties the active account but keeps the accounts',
      () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1']));
    final c = container();
    final notifier = await started(c);
    await notifier.clearCatalog();
    final state = c.read(tikTokArchiveProvider);
    expect(state.accounts, hasLength(1));
    expect(state.activeAccountId, isNotNull);
    expect(state.catalog, isNull);
  });
}
