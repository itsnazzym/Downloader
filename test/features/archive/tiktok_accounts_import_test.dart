import 'dart:async';
import 'dart:convert';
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
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_import_routing.dart';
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

String _export({String? handle, required List<String> ids}) => jsonEncode({
  if (handle != null)
    'Profile And Settings': {
      'Profile Info': {
        'ProfileMap': {'userName': handle},
      },
    },
  'Likes and Favorites': {
    'Favorite Videos': {
      'FavoriteVideoList': [
        for (final id in ids)
          {
            'Date': '2026-01-01 10:00:00',
            'Link': 'https://www.tiktokv.com/share/video/$id/',
          },
      ],
    },
  },
});

/// Holds the first import of every account until [gate] completes.
class _GatedRepository extends TikTokArchiveRepositoryImpl {
  _GatedRepository(
    this.dir,
    this.gate,
    this.reached, {
    super.storage,
    super.recoverLegacy,
  });
  final Directory dir;
  final Completer<void> gate;
  final Completer<void> reached;

  @override
  TikTokArchiveRepositoryImpl forAccount(
    String accountId, {
    required bool recoverLegacy,
  }) => _GatedRepository(
    dir,
    gate,
    reached,
    storage: TikTokArchiveStorage(supportDirectory: dir, accountId: accountId),
    recoverLegacy: recoverLegacy,
  );

  @override
  Future<TikTokArchiveCatalog> importFromFile(String filePath) async {
    if (!reached.isCompleted) reached.complete();
    await gate.future;
    return super.importFromFile(filePath);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUp(() async {
    // Alone in its own parent: the old-install recovery scans sibling folders
    // and must not find another test's catalog.
    dir = Directory(
      '${Directory.systemTemp.createTempSync('tiktok_import_').path}/current',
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

  String writeExport({String? handle, required List<String> ids}) {
    final file = File('${dir.path}/export_${ids.join('_')}.json')
      ..writeAsStringSync(_export(handle: handle, ids: ids));
    return file.path;
  }

  ProviderContainer container([TikTokArchiveRepositoryImpl? repository]) {
    final c = ProviderContainer(
      overrides: [
        tikTokArchiveRepositoryProvider.overrideWithValue(
          repository ??
              TikTokArchiveRepositoryImpl(
                storage: TikTokArchiveStorage(supportDirectory: dir),
              ),
        ),
        tikTokAccountStoreProvider.overrideWithValue(
          TikTokAccountStore(supportDirectory: dir),
        ),
        tikTokAutoDiscoveryPathProvider.overrideWithValue(null),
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
    return c;
  }

  Future<TikTokArchiveCatalog?> savedOf(String accountId) =>
      TikTokArchiveStorage(
        supportDirectory: dir,
        accountId: accountId,
      ).loadCatalog();

  /// Two accounts: "Perso" (active, no handle) and "Pro" (handle pro.tv).
  Future<({ProviderContainer c, TikTokArchiveNotifier n, String a, String b})>
  twoAccounts([TikTokArchiveRepositoryImpl? repository]) async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1']));
    final c = container(repository);
    final n = c.read(tikTokArchiveProvider.notifier);
    await n.initialized;
    final a = c.read(tikTokArchiveProvider).activeAccountId!;
    await n.createAccount('Pro', handle: 'pro.tv');
    final b = c.read(tikTokArchiveProvider).activeAccountId!;
    await n.switchAccount(a);
    return (c: c, n: n, a: a, b: b);
  }

  group('routeImport', () {
    const perso = TikTokArchiveAccount(id: 'a', displayName: 'Perso');
    const pro = TikTokArchiveAccount(
      id: 'b',
      displayName: 'Pro',
      handle: 'pro.tv',
    );

    test('a matching handle uses that account, case-insensitively', () {
      final route = routeImport(accounts: [perso, pro], handle: 'Pro.TV');
      expect(route, isA<UseAccount>());
      expect((route as UseAccount).accountId, 'b');
    });

    test('no account yet creates one named after the handle', () {
      final route = routeImport(accounts: const [], handle: 'new.one');
      expect(route, isA<CreateAccount>());
      expect((route as CreateAccount).handle, 'new.one');
    });

    test('an unknown handle with accounts asks', () {
      expect(
        routeImport(accounts: [perso, pro], handle: 'other'),
        isA<AskAccount>(),
      );
    });

    test('no handle with accounts asks, even with a single account', () {
      expect(routeImport(accounts: [perso], handle: null), isA<AskAccount>());
    });
  });

  test('a matching handle imports into that account without switching and '
      'the message names it', () async {
    final t = await twoAccounts();
    await t.n.importFromPath(writeExport(handle: 'pro.tv', ids: ['7001']));

    final saved = await savedOf(t.b);
    expect(saved!.videos.map((v) => v.id), contains('7001'));
    final state = t.c.read(tikTokArchiveProvider);
    expect(state.activeAccountId, t.a);
    expect(state.catalog!.videos.map((v) => v.id), ['1']);
    expect(state.syncMessage, contains('Pro'));
    expect(state.isLoading, isFalse);
  });

  test('an unknown handle asks; picking an account stores the handle on it, '
      'switches to it and imports', () async {
    final t = await twoAccounts();
    await t.n.importFromPath(writeExport(handle: 'perso.tv', ids: ['7002']));

    var state = t.c.read(tikTokArchiveProvider);
    expect(state.pendingImport!.handle, 'perso.tv');
    expect(state.isLoading, isFalse);
    expect((await savedOf(t.a))!.videos.map((v) => v.id), ['1']);

    expect(
      await t.n.resolvePendingImport(accountId: t.a),
      AccountEditResult.ok,
    );
    state = t.c.read(tikTokArchiveProvider);
    expect(state.pendingImport, isNull);
    expect(
      state.accounts.firstWhere((a) => a.id == t.a).handle,
      'perso.tv',
    );
    expect((await savedOf(t.a))!.videos.map((v) => v.id), contains('7002'));
  });

  test('picking an account that already has a handle replaces it (TikTok '
      'renamed)', () async {
    final t = await twoAccounts();
    await t.n.importFromPath(writeExport(handle: 'renamed.tv', ids: ['7010']));
    expect(t.c.read(tikTokArchiveProvider).pendingImport, isNotNull);

    await t.n.resolvePendingImport(accountId: t.b);

    final pro = t.c
        .read(tikTokArchiveProvider)
        .accounts
        .firstWhere((a) => a.id == t.b);
    expect(pro.handle, 'renamed.tv');
    final persisted = await TikTokAccountStore(
      supportDirectory: dir,
    ).load(defaultName: 'x');
    expect(persisted.accounts.firstWhere((a) => a.id == t.b).handle, 'renamed.tv');
  });

  test('picking another account makes it the active one', () async {
    final t = await twoAccounts();
    await t.n.importFromPath(writeExport(ids: ['7003']));
    await t.n.resolvePendingImport(accountId: t.b);

    expect(t.c.read(tikTokArchiveProvider).activeAccountId, t.b);
    expect((await savedOf(t.b))!.videos.map((v) => v.id), contains('7003'));
    expect((await savedOf(t.a))!.videos.map((v) => v.id), ['1']);
  });

  test('a new account from the prompt takes the handle; a bad name keeps the '
      'prompt open', () async {
    final t = await twoAccounts();
    await t.n.importFromPath(writeExport(handle: 'third.tv', ids: ['7004']));

    expect(
      await t.n.resolvePendingImport(newAccountName: 'pro'),
      AccountEditResult.duplicateName,
    );
    expect(t.c.read(tikTokArchiveProvider).pendingImport, isNotNull);

    expect(
      await t.n.resolvePendingImport(newAccountName: 'Troisième'),
      AccountEditResult.ok,
    );
    final state = t.c.read(tikTokArchiveProvider);
    expect(state.pendingImport, isNull);
    expect(state.activeAccount!.displayName, 'Troisième');
    expect(state.activeAccount!.handle, 'third.tv');
    expect((await savedOf(state.activeAccountId!))!.videos, isNotEmpty);
  });

  test('cancelPendingImport imports nothing', () async {
    final t = await twoAccounts();
    await t.n.importFromPath(writeExport(ids: ['7005']));
    t.n.cancelPendingImport();

    expect(t.c.read(tikTokArchiveProvider).pendingImport, isNull);
    expect((await savedOf(t.a))!.videos.map((v) => v.id), ['1']);
    expect((await savedOf(t.b)), isNull);
  });

  test('an import started on one account lands there when the user switches '
      'away meanwhile', () async {
    final gate = Completer<void>();
    final reached = Completer<void>();
    final t = await twoAccounts(
      _GatedRepository(
        dir,
        gate,
        reached,
        storage: TikTokArchiveStorage(supportDirectory: dir),
      ),
    );
    // "pro.tv" matches Pro, which is not the account on screen.
    final running = t.n.importFromPath(
      writeExport(handle: 'pro.tv', ids: ['7006']),
    );
    await reached.future;
    await t.n.switchAccount(t.b);
    await t.n.switchAccount(t.a);
    gate.complete();
    await running;

    expect((await savedOf(t.b))!.videos.map((v) => v.id), contains('7006'));
    expect((await savedOf(t.a))!.videos.map((v) => v.id), ['1']);
    expect(t.c.read(tikTokArchiveProvider).isLoading, isFalse);
  });

  test('without a usable registry an import goes straight to the one account',
      () async {
    await TikTokArchiveStorage(
      supportDirectory: dir,
    ).saveCatalog(_catalog(['1']));
    final repo = TikTokArchiveRepositoryImpl(
      storage: TikTokArchiveStorage(supportDirectory: dir),
    );
    final c = ProviderContainer(
      overrides: [
        tikTokArchiveRepositoryProvider.overrideWithValue(repo),
        tikTokAccountStoreProvider.overrideWithValue(_BrokenStore()),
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
    await n.importFromPath(writeExport(ids: ['7007']), announce: false);

    expect(c.read(tikTokArchiveProvider).pendingImport, isNull);
    expect(
      c.read(tikTokArchiveProvider).catalog!.videos.map((v) => v.id),
      contains('7007'),
    );
  });
}

class _BrokenStore extends TikTokAccountStore {
  @override
  Future<TikTokAccountRegistry> load({required String defaultName}) async =>
      throw const FileSystemException('unavailable');
}
