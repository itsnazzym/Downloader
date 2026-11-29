import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/core/services/local_server_service.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_account_store.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_archive_storage.dart';
import 'package:tapload/features/archive/data/repositories/tiktok_archive_repository_impl.dart';
import 'package:tapload/features/archive/data/services/tiktok_availability_verifier.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_video_cache_provider.dart';
import 'package:tapload/features/downloader/domain/entities/download_item.dart';
import 'package:tapload/features/downloader/domain/entities/download_request.dart';
import 'package:tapload/features/downloader/domain/enums/download_status.dart';
import 'package:tapload/features/downloader/presentation/providers/downloader_provider.dart';

import '../../visual/visual_fakes.dart';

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

TikTokCollectionSnapshot _humour(List<String> ids) => TikTokCollectionSnapshot(
  id: 'c-humour',
  name: 'Humour',
  videoIds: ids,
  complete: true,
  declaredTotal: ids.length,
);

class _OneBrowserServer extends LocalServerService {
  _OneBrowserServer(super.ref);

  @override
  int requestTikTokCollectionsSync({required int requestId}) => 1;
}

DownloadItem _downloaded(String id) => DownloadItem(
  id: 'dl-$id',
  request: DownloadRequest(url: 'https://www.tiktokv.com/share/video/$id/'),
  title: id,
  status: DownloadStatus.completed,
  progress: 1,
  filePath: 'C:/Videos/$id.mp4',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late Directory cacheDir;

  setUp(() async {
    dir = Directory(
      '${Directory.systemTemp.createTempSync('tiktok_unavail_').path}/current',
    )..createSync();
    cacheDir = Directory.systemTemp.createTempSync('tiktok_unavail_cache_');
    SharedPreferences.setMockInitialValues({'locale': 'fr'});
    initPrefs(await SharedPreferences.getInstance());
  });
  tearDown(() {
    for (final d in [dir.parent, cacheDir]) {
      try {
        if (d.existsSync()) d.deleteSync(recursive: true);
      } on FileSystemException {
        // A background save may still hold a file on Windows.
      }
    }
  });

  Future<TikTokArchiveCatalog?> savedOf(String id) =>
      TikTokArchiveStorage(supportDirectory: dir, accountId: id).loadCatalog();

  /// Account A ("Perso", shown) holds [mine]; account B ("Pro") holds ['2'].
  /// [answers] says what TikTok replies per id (default: available).
  Future<
    ({
      ProviderContainer c,
      TikTokArchiveNotifier n,
      String a,
      String b,
      List<String> probed,
      List<TikTokAvailabilityVerifier> verifiers,
      FakeDownloaderRepository library,
    })
  >
  setup(
    List<String> mine,
    Map<String, TikTokAvailability> answers, {
    Future<void> Function(String id)? gate,
    int batchSize = 50,
    bool disposeByTest = false,
  }) async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(mine));
    final probed = <String>[];
    final verifiers = <TikTokAvailabilityVerifier>[];
    final library = FakeDownloaderRepository([
      for (final id in mine) _downloaded(id),
    ]);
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
        localServerServiceProvider.overrideWith(
          (ref) => _OneBrowserServer(ref),
        ),
        downloaderRepositoryProvider.overrideWithValue(library),
        persistenceServiceProvider.overrideWithValue(FakePersistence()),
        tiktokVideoCacheServiceProvider.overrideWith((ref) {
          final service = TikTokVideoCacheService(cacheDirectory: cacheDir);
          ref.onDispose(service.dispose);
          return service;
        }),
        tiktokAvailabilityVerifierFactoryProvider.overrideWith(
          (ref) => () {
            final verifier = TikTokAvailabilityVerifier(
              probe: (id, url) async {
                probed.add(id);
                if (gate != null) await gate(id);
                return answers[id] ?? TikTokAvailability.available;
              },
              pause: Duration.zero,
              retryDelay: Duration.zero,
              batchSize: batchSize,
              delay: (d) async {},
            );
            verifiers.add(verifier);
            return verifier;
          },
        ),
      ],
    );
    if (!disposeByTest) addTearDown(c.dispose);
    c.listen(downloadListProvider, (_, _) {});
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
    return (
      c: c,
      n: n,
      a: a,
      b: b,
      probed: probed,
      verifiers: verifiers,
      library: library,
    );
  }

  Future<void> sync(
    TikTokArchiveNotifier n,
    List<String> classified, {
    int? requestId,
  }) => n.applyCollectionSync(
    [_humour(classified)],
    collectionListComplete: true,
    requestId: requestId,
    verifyUnavailable: true,
  );

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 80));

  test(
    'deleted and private favorites leave the archive, others stay',
    () async {
      final t = await setup(
        ['g1', 'p1', 'ok1', 'u1', 'c1'],
        {
          'g1': TikTokAvailability.deleted,
          'p1': TikTokAvailability.private,
          'u1': TikTokAvailability.unknown,
        },
      );
      await sync(t.n, ['c1']);
      await t.n.debugUnavailableCheck;

      final shown = t.c.read(tikTokArchiveProvider).catalog!;
      expect(
        shown.videos.map((v) => v.id),
        unorderedEquals(['ok1', 'u1', 'c1']),
      );
      expect(
        (await savedOf(t.a))!.videos.map((v) => v.id),
        unorderedEquals(['ok1', 'u1', 'c1']),
      );
      expect(t.probed.toSet(), {
        'g1',
        'p1',
        'ok1',
        'u1',
      }, reason: 'classified favorites are not probed');
    },
  );

  test('downloaded files and library rows are left alone', () async {
    final t = await setup(['g1', 'c1'], {'g1': TikTokAvailability.deleted});
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await sync(t.n, ['c1']);
    await t.n.debugUnavailableCheck;

    expect(t.c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id), [
      'c1',
    ]);
    expect(t.library.deleteFilesCalls, isEmpty);
    expect(t.c.read(downloadListProvider).valueOrNull!.map((e) => e.id), [
      'dl-g1',
      'dl-c1',
    ]);
  });

  test('unknown answers never remove anything', () async {
    final t = await setup(
      ['u1', 'u2'],
      {'u1': TikTokAvailability.unknown, 'u2': TikTokAvailability.unknown},
    );
    await sync(t.n, []);
    await t.n.debugUnavailableCheck;

    expect(t.c.read(tikTokArchiveProvider).catalog!.videos, hasLength(2));
    expect((await savedOf(t.a))!.videos, hasLength(2));
    expect(t.c.read(tiktokVideoCacheServiceProvider).unavailableIds, isEmpty);
  });

  test(
    'the account the sync was started for is checked, not the displayed one',
    () async {
      final t = await setup(
        ['g1', 'c1'],
        {'g1': TikTokAvailability.deleted, '2': TikTokAvailability.deleted},
      );
      t.n.triggerExtensionSync(); // request 1, for Perso
      await t.n.switchAccount(t.b);
      await sync(t.n, ['c1'], requestId: 1);
      await t.n.debugUnavailableCheck;

      expect((await savedOf(t.a))!.videos.map((v) => v.id), ['c1']);
      expect(t.probed, isNot(contains('2')));
      expect(t.c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id), [
        '2',
      ]);
      expect((await savedOf(t.b))!.videos.map((v) => v.id), ['2']);
    },
  );

  test('ids already known as gone are not probed again', () async {
    final t = await setup(['g1', 'ok1', 'c1'], {});
    await t.c.read(tiktokVideoCacheServiceProvider).recordUnavailableBatch({
      'g1': TikTokAvailability.deleted,
    });
    await sync(t.n, ['c1']);
    await t.n.debugUnavailableCheck;

    expect(t.probed, ['ok1']);
    expect(
      t.c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      unorderedEquals(['ok1', 'c1']),
    );
  });

  test('a sync without the flag does not check anything', () async {
    final t = await setup(['g1', 'c1'], {'g1': TikTokAvailability.deleted});
    await t.n.applyCollectionSync([
      _humour(['c1']),
    ], collectionListComplete: true);
    await settle();

    expect(t.probed, isEmpty);
    expect(t.verifiers, isEmpty);
  });

  test('a new sync stops the run in progress', () async {
    final gate = Completer<void>();
    final t = await setup(['a1', 'b1'], {}, gate: (_) => gate.future);
    await sync(t.n, []);
    await settle();
    expect(t.verifiers, hasLength(1));
    expect(t.verifiers.first.stopped, isFalse);

    await sync(t.n, []);
    expect(t.verifiers.first.stopped, isTrue);
    expect(t.verifiers, hasLength(2));
    gate.complete();
    await t.n.debugUnavailableCheck;
  });

  test('closing the app stops the run', () async {
    final gate = Completer<void>();
    final t = await setup(
      ['a1', 'b1'],
      {},
      gate: (_) => gate.future,
      disposeByTest: true,
    );
    await sync(t.n, []);
    await settle();

    t.c.dispose();
    expect(t.verifiers.single.stopped, isTrue);
    gate.complete();
    await settle();
  });

  test('the sync message gets one line with the tally', () async {
    final t = await setup(
      ['g1', 'g2', 'p1', 'ok1', 'c1'],
      {
        'g1': TikTokAvailability.deleted,
        'g2': TikTokAvailability.deleted,
        'p1': TikTokAvailability.private,
      },
    );
    await sync(t.n, ['c1']);
    t.n.setExtensionSyncResult(ok: true, message: '5 vidéos synchronisées.');
    await t.n.debugUnavailableCheck;

    expect(
      t.c.read(tikTokArchiveProvider).syncMessage,
      '3 introuvables (2 supprimées, 1 privée). 5 vidéos synchronisées.',
    );
  });

  test('the line follows the progress while the check runs', () async {
    final second = Completer<void>();
    final t = await setup(
      ['g1', 'ok1'],
      {'g1': TikTokAvailability.deleted},
      batchSize: 1,
      gate: (id) => id == 'g1' ? Future<void>.value() : second.future,
    );
    await sync(t.n, []);
    t.n.setExtensionSyncResult(ok: true, message: 'Fait.');
    await settle();

    expect(
      t.c.read(tikTokArchiveProvider).syncMessage,
      'Vérification 1/2 · 1 introuvable (1 supprimée). Fait.',
    );
    second.complete();
    await t.n.debugUnavailableCheck;
    expect(
      t.c.read(tikTokArchiveProvider).syncMessage,
      '1 introuvable (1 supprimée). Fait.',
    );
  });

  test('nothing found, no line', () async {
    final t = await setup(['ok1'], {});
    await sync(t.n, []);
    t.n.setExtensionSyncResult(ok: true, message: 'Fait.');
    await t.n.debugUnavailableCheck;

    expect(t.c.read(tikTokArchiveProvider).syncMessage, 'Fait.');
  });

  test('a failed sync keeps its own message', () async {
    final t = await setup(['g1'], {'g1': TikTokAvailability.deleted});
    await sync(t.n, []);
    await t.n.debugUnavailableCheck;
    t.n.setExtensionSyncResult(ok: false, message: 'Échec.');

    expect(t.c.read(tikTokArchiveProvider).syncMessage, 'Échec.');
  });
}
