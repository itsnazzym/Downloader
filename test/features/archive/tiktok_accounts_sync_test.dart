import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/core/services/local_server_service.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_account_store.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_archive_storage.dart';
import 'package:tapload/features/archive/data/repositories/tiktok_archive_repository_impl.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_video_cache_provider.dart';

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
          collectionName: 'Tech',
        ),
    ],
    collections: [TikTokCollectionItem(name: 'Tech', videoCount: ids.length)],
    totalFavorites: ids.length,
  );
}

TikTokCollectionSnapshot _humour(String videoId) => TikTokCollectionSnapshot(
  id: 'c-humour',
  name: 'Humour',
  videoIds: [videoId],
  complete: true,
  declaredTotal: 1,
);

/// Pretends one browser extension received the sync request.
class _OneBrowserServer extends LocalServerService {
  _OneBrowserServer(super.ref);

  @override
  int requestTikTokCollectionsSync({required int requestId}) => 1;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUp(() async {
    // Alone in its own parent: the old-install recovery scans sibling folders
    // and must not find another test's catalog.
    dir = Directory(
      '${Directory.systemTemp.createTempSync('tiktok_sync_').path}/current',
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

  Future<TikTokArchiveCatalog?> savedOf(String id) => TikTokArchiveStorage(
    supportDirectory: dir,
    accountId: id,
  ).loadCatalog();

  /// "Perso" (no handle) and "Pro" (handle pro.tv), Perso on screen.
  Future<({ProviderContainer c, TikTokArchiveNotifier n, String a, String b})>
  twoAccounts() async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1']));
    final c = ProviderContainer(
      overrides: [
        tikTokArchiveRepositoryProvider.overrideWithValue(
          TikTokArchiveRepositoryImpl(
            storage: TikTokArchiveStorage(supportDirectory: dir),
          ),
        ),
        tikTokAccountStoreProvider.overrideWithValue(
          TikTokAccountStore(supportDirectory: dir),
        ),
        tikTokAutoDiscoveryPathProvider.overrideWithValue(null),
        localServerServiceProvider.overrideWith((ref) => _OneBrowserServer(ref)),
        tiktokVideoCacheServiceProvider.overrideWith((ref) {
          final service = TikTokVideoCacheService(
            cacheDirectory: Directory.systemTemp,
          );
          ref.onDispose(service.dispose);
          return service;
        }),
      ],
    );
    addTearDown(c.dispose);
    final n = c.read(tikTokArchiveProvider.notifier);
    await n.initialized;
    final a = c.read(tikTokArchiveProvider).activeAccountId!;
    await n.createAccount('Pro', handle: 'pro.tv');
    final b = c.read(tikTokArchiveProvider).activeAccountId!;
    await TikTokArchiveStorage(
      supportDirectory: dir,
      accountId: b,
    ).saveCatalog(_catalog(['2']));
    await n.switchAccount(a);
    return (c: c, n: n, a: a, b: b);
  }

  Future<bool> hasHumour(String id) async => (await savedOf(
    id,
  ))!.collections.any((collection) => collection.name == 'Humour');

  test('a matching session handle applies the sync', () async {
    final t = await twoAccounts();
    await t.n.switchAccount(t.b);
    await t.n.applyCollectionSync(
      [_humour('2')],
      collectionListComplete: true,
      accountHandle: '@Pro.TV',
    );
    expect(await hasHumour(t.b), isTrue);
  });

  test('an account without a handle takes the session handle', () async {
    final t = await twoAccounts();
    await t.n.applyCollectionSync(
      [_humour('1')],
      collectionListComplete: true,
      accountHandle: 'perso.tv',
    );
    expect(await hasHumour(t.a), isTrue);
    expect(
      t.c.read(tikTokArchiveProvider).activeAccount!.handle,
      'perso.tv',
    );
  });

  test('a different session handle is refused and changes nothing', () async {
    final t = await twoAccounts();
    await t.n.switchAccount(t.b);
    await expectLater(
      t.n.applyCollectionSync(
        [_humour('2')],
        collectionListComplete: true,
        accountHandle: 'someone.else',
      ),
      throwsA(
        isA<TikTokAccountMismatch>()
            .having((e) => e.sessionHandle, 'sessionHandle', 'someone.else')
            .having((e) => e.accountName, 'accountName', 'Pro'),
      ),
    );
    expect(await hasHumour(t.b), isFalse);
  });

  test('a handle owned by another account is refused even when the bound '
      'account has none', () async {
    final t = await twoAccounts();
    await expectLater(
      t.n.applyCollectionSync(
        [_humour('1')],
        collectionListComplete: true,
        accountHandle: 'pro.tv',
      ),
      throwsA(isA<TikTokAccountMismatch>()),
    );
    expect(await hasHumour(t.a), isFalse);
    expect(await hasHumour(t.b), isFalse);
  });

  test('without a handle (old extension) the sync goes to the account it '
      'was started for, even after a switch', () async {
    final t = await twoAccounts();
    t.n.triggerExtensionSync();
    await t.n.switchAccount(t.b);
    await t.n.applyCollectionSync(
      [_humour('1')],
      collectionListComplete: true,
      requestId: 1,
    );
    t.n.setExtensionSyncResult(ok: true, message: 'done');

    expect(await hasHumour(t.a), isTrue);
    expect(await hasHumour(t.b), isFalse);
    expect(
      t.c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      ['2'],
    );
  });

  test('a late answer to an older request lands in the account that request '
      'was started for', () async {
    final t = await twoAccounts();
    t.n.triggerExtensionSync(); // request 1, for Perso
    await t.n.switchAccount(t.b);
    t.n.triggerExtensionSync(); // request 2, for Pro
    await t.n.applyCollectionSync(
      [_humour('1')],
      collectionListComplete: true,
      requestId: 1,
    );
    t.n.setExtensionSyncResult(ok: true, message: 'done');

    expect(await hasHumour(t.a), isTrue);
    expect(await hasHumour(t.b), isFalse);
  });

  test('an answer that no request asked for goes to the displayed account',
      () async {
    final t = await twoAccounts();
    t.n.triggerExtensionSync(); // bound to Perso, never answered
    await t.n.switchAccount(t.b);
    await t.n.applyCollectionSync([_humour('2')], collectionListComplete: true);
    t.n.setExtensionSyncResult(ok: true, message: 'done');

    expect(await hasHumour(t.b), isTrue);
    expect(await hasHumour(t.a), isFalse);
  });

  test('importing a mapping by hand goes to the displayed account, not to an '
      'account a sync was started for', () async {
    final t = await twoAccounts();
    t.n.triggerExtensionSync();
    await t.n.switchAccount(t.b);
    await t.n.updateCollectionMapping({
      'Humour': ['2'],
    });
    t.n.setExtensionSyncResult(ok: true, message: 'done');

    expect((await savedOf(t.b))!.suggestions, isNotEmpty);
    expect((await savedOf(t.a))!.suggestions, isEmpty);
  });
}
