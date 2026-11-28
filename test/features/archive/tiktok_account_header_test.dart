import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_account_store.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_archive_storage.dart';
import 'package:tapload/features/archive/data/repositories/tiktok_archive_repository_impl.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_video_cache_provider.dart';
import 'package:tapload/features/archive/presentation/views/widgets/tiktok_account_bar.dart';
import 'package:tapload/features/archive/presentation/views/widgets/tiktok_account_dialogs.dart';
import 'package:tapload/l10n/app_localizations.dart';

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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUp(() async {
    // Alone in its own parent: the old-install recovery scans sibling folders
    // and must not find another test's catalog.
    dir = Directory(
      '${Directory.systemTemp.createTempSync('tiktok_header_').path}/current',
    )..createSync();
    SharedPreferences.setMockInitialValues({'locale': 'fr'});
    initPrefs(await SharedPreferences.getInstance());
  });
  tearDown(() {
    try {
      if (dir.parent.existsSync()) dir.parent.deleteSync(recursive: true);
    } on FileSystemException {
      // A background save may still hold a file on Windows.
    }
  });

  /// Everything async runs in the real zone: the notifier starts file and
  /// isolate work that a fake-async test zone would never complete.
  Future<(ProviderContainer, TikTokArchiveNotifier)> start(
    WidgetTester tester,
  ) async {
    final started = await tester.runAsync(() async {
      final container = ProviderContainer(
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
          tiktokVideoCacheServiceProvider.overrideWith((ref) {
            final service = TikTokVideoCacheService(
              cacheDirectory: Directory.systemTemp,
            );
            ref.onDispose(service.dispose);
            return service;
          }),
        ],
      );
      await TikTokArchiveStorage(
        supportDirectory: dir,
      ).saveCatalog(_catalog(['1', '2']));
      final notifier = container.read(tikTokArchiveProvider.notifier);
      await notifier.initialized;
      return (container, notifier);
    });
    addTearDown(started!.$1.dispose);
    return started;
  }

  Future<void> pumpBar(
    WidgetTester tester,
    ProviderContainer container, {
    Locale locale = const Locale('fr'),
    double width = 800,
  }) async {
    tester.view.physicalSize = Size(width, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: TikTokAccountScope(child: Center(child: Text('page'))),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  /// Lets real file/isolate work started by a tap finish, then repaints.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('one account: its name is shown, with no switcher', (
    tester,
  ) async {
    final (container, _) = await start(tester);
    await pumpBar(tester, container);

    expect(find.text('Mon compte'), findsOneWidget);
    expect(find.byIcon(Icons.expand_more_rounded), findsNothing);
    expect(find.text('page'), findsOneWidget);
  });

  testWidgets('one account: tapping the name renames it', (tester) async {
    final (container, _) = await start(tester);
    await pumpBar(tester, container);

    await tester.tap(find.text('Mon compte'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Perso');
    await tester.tap(find.text('Enregistrer'));
    await settle(tester);

    expect(find.text('Perso'), findsOneWidget);
    expect(container.read(tikTokArchiveProvider).activeAccount!.displayName,
        'Perso');
  });

  testWidgets('two accounts: a selector lists them and switches', (
    tester,
  ) async {
    final (container, notifier) = await start(tester);
    await tester.runAsync(() => notifier.createAccount('Pro'));
    final first = container.read(tikTokArchiveProvider).accounts.first.id;
    await pumpBar(tester, container);

    expect(find.text('Pro'), findsOneWidget);
    expect(find.byIcon(Icons.expand_more_rounded), findsOneWidget);
    await tester.tap(find.text('Pro'));
    await tester.pumpAndSettle();
    expect(find.text('Mon compte'), findsOneWidget);
    expect(find.text('Renommer le compte'), findsOneWidget);
    expect(find.text('Supprimer le compte'), findsOneWidget);
    expect(find.text('Nouveau compte'), findsOneWidget);

    await tester.tap(
      find.widgetWithText(CheckedPopupMenuItem<Object>, 'Mon compte'),
    );
    await settle(tester);
    expect(container.read(tikTokArchiveProvider).activeAccountId, first);
  });

  testWidgets('the menu shows the TikTok handle and can forget it', (
    tester,
  ) async {
    final (container, notifier) = await start(tester);
    await tester.runAsync(() => notifier.createAccount('Pro', handle: 'pro.tv'));
    await pumpBar(tester, container);

    await tester.tap(find.text('Pro'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Oublier @pro.tv'));
    await settle(tester);

    expect(container.read(tikTokArchiveProvider).activeAccount!.handle, isNull);
  });

  testWidgets('a duplicate name is refused inline', (tester) async {
    final (container, notifier) = await start(tester);
    await tester.runAsync(() => notifier.createAccount('Pro'));
    await pumpBar(tester, container);

    await tester.tap(find.text('Pro'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Renommer le compte'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'mon compte');
    await tester.tap(find.text('Enregistrer'));
    await settle(tester);

    expect(find.text('Un compte porte déjà ce nom.'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('delete asks first, names the video count, then removes', (
    tester,
  ) async {
    final (container, notifier) = await start(tester);
    await tester.runAsync(() => notifier.createAccount('Pro'));
    await tester.runAsync(
      () => notifier.debugCommitCatalog(
        container.read(tikTokArchiveProvider).activeAccountId!,
        _catalog(['7', '8', '9']),
      ),
    );
    await pumpBar(tester, container);

    await tester.tap(find.text('Pro'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer le compte'));
    await settle(tester);
    expect(find.textContaining('3 vidéos'), findsOneWidget);

    await tester.tap(find.text('Supprimer'));
    await settle(tester);
    expect(container.read(tikTokArchiveProvider).accounts, hasLength(1));
    expect(find.text('Mon compte'), findsOneWidget);
  });

  testWidgets('the import prompt offers the accounts and a new one', (
    tester,
  ) async {
    final (container, notifier) = await start(tester);
    await tester.runAsync(() => notifier.createAccount('Pro'));
    final proId = container.read(tikTokArchiveProvider).activeAccountId!;
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('fr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, _) => TextButton(
                onPressed: () => showAccountPrompt(
                  context,
                  ref,
                  const PendingImport(
                    path: '/nowhere.json',
                    handle: 'x.tv',
                    announce: false,
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('De quel compte vient cette archive ?'), findsOneWidget);
    expect(find.textContaining('@x.tv'), findsOneWidget);
    expect(find.text('Mon compte'), findsOneWidget);
    expect(find.text('Pro'), findsOneWidget);
    expect(find.text('Nouveau compte'), findsOneWidget);
    // The account on screen is the suggested pick.
    expect(
      tester.widget<RadioGroup<String>>(find.byType(RadioGroup<String>)).groupValue,
      proId,
    );
  });

  testWidgets('Arabic on a narrow window lays out without overflow', (
    tester,
  ) async {
    final (container, notifier) = await start(tester);
    await tester.runAsync(
      () => notifier.createAccount('حساب شخصي طويل جدا جدا جدا جدا'),
    );
    await pumpBar(tester, container, locale: const Locale('ar'), width: 320);

    expect(tester.takeException(), isNull);
    expect(find.byIcon(Icons.expand_more_rounded), findsOneWidget);
  });
}
