// Renders the archive with the account bar (one account, two accounts, the
// account menu, the import prompt) in two designs to
// build/visual/surface_accounts_*.png, to check by eye. Fails only on a crash.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/core/router/app_router.dart';
import 'package:tapload/core/services/download_stats_service.dart';
import 'package:tapload/core/setup/dependency_bootstrap_provider.dart';
import 'package:tapload/core/theme/app_theme.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_account_store.dart';
import 'package:tapload/features/archive/data/datasources/tiktok_archive_storage.dart';
import 'package:tapload/features/archive/data/repositories/tiktok_archive_repository_impl.dart';
import 'package:tapload/features/archive/data/services/tiktok_availability_verifier.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_video_cache_provider.dart';
import 'package:tapload/features/designs/porcelaine/porcelaine_workspace_model.dart';
import 'package:tapload/features/designs/signal/signal_home.dart';
import 'package:tapload/features/downloader/presentation/providers/downloader_provider.dart';
import 'package:tapload/features/downloader/presentation/providers/filtered_downloads_provider.dart';
import 'package:tapload/features/onboarding/data/onboarding_store.dart';
import 'package:tapload/features/transfer/presentation/transfer_controller.dart';
import 'package:tapload/l10n/app_localizations.dart';
import 'package:tapload/showcase/showcase_data.dart';

import '../../visual/visual_fakes.dart';
import '../../visual/visual_harness.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await setUpVisualEnvironment();
    await prefs.setBool(OnboardingStore.prefsKey, true);
  });

  tearDown(() => PlatformInfo.debugForceMobile = null);

  /// Opens /archive in [preset] on a real notifier (not the showcase one) with
  /// the showcase catalog saved in a temp folder; [steps] drives the accounts.
  Future<void> render(
    WidgetTester tester,
    String name,
    ThemePreset preset,
    Brightness brightness, {
    required Future<void> Function(ProviderContainer c, WidgetTester t) steps,
    List<Override> overrides = const [],
  }) async {
    tester.view.physicalSize = const Size(2560, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    PlatformInfo.debugForceMobile = false;
    final items = sampleDownloads();
    final dir = Directory(
      '${Directory.systemTemp.createTempSync('accounts_visual_').path}/current',
    )..createSync();
    addTearDown(() {
      try {
        dir.parent.deleteSync(recursive: true);
      } on FileSystemException {
        // A background save may still hold a file on Windows.
      }
    });
    final container = ProviderContainer(
      overrides: [
        ...baseOverrides(),
        dependencyBootstrapProvider.overrideWith(
          (ref) => DependencyBootstrapNotifier.ready(),
        ),
        downloaderRepositoryProvider.overrideWith(
          (ref) => FakeDownloaderRepository(items),
        ),
        persistenceServiceProvider.overrideWith((ref) => FakePersistence()),
        downloadListProvider.overrideWith(
          (ref) => PinnedDownloadList(
            ref.read(downloaderRepositoryProvider),
            ref,
            items,
          ),
        ),
        downloadStatsProvider.overrideWith((ref) => FakeStatsNotifier()),
        designFreeSpaceProvider.overrideWith(
          (ref) async => 412 * 1024 * 1024 * 1024,
        ),
        tikTokArchiveRepositoryProvider.overrideWithValue(
          TikTokArchiveRepositoryImpl(
            storage: TikTokArchiveStorage(supportDirectory: dir),
          ),
        ),
        tikTokAccountStoreProvider.overrideWithValue(
          TikTokAccountStore(supportDirectory: dir),
        ),
        tikTokAutoDiscoveryPathProvider.overrideWithValue(null),
        ...overrides,
        transferControllerProvider.overrideWith(
          (ref) => FakeTransferController(ref),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.runAsync(() async {
      await TikTokArchiveStorage(
        supportDirectory: dir,
      ).saveCatalog(createShowcaseArchive());
      await container.read(tikTokArchiveProvider.notifier).initialized;
    });
    final router = container.read(routerProvider);
    final key = GlobalKey();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: RepaintBoundary(
          key: key,
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            locale: const Locale('fr'),
            theme: AppTheme.fromPalette(preset, brightness),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      ),
    );
    await settle(tester);
    router.go('/archive');
    await settle(tester);
    await steps(container, tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 100));
    final out = await capture(tester, key, 'surface_accounts_$name');
    // ignore: avoid_print
    print('[accounts] $name -> $out');
    await tester.pumpWidget(const SizedBox());
  }

  for (final (id, preset, brightness) in [
    ('porcelaine', ThemePresets.porcelaine, Brightness.light),
    ('terminal', ThemePresets.terminal, Brightness.dark),
  ]) {
    testWidgets('$id: one account', (tester) async {
      await render(
        tester,
        '${id}_one',
        preset,
        brightness,
        steps: (c, t) async {},
      );
    });

    testWidgets('$id: two accounts, menu open', (tester) async {
      await render(
        tester,
        '${id}_menu',
        preset,
        brightness,
        steps: (c, t) async {
          final notifier = c.read(tikTokArchiveProvider.notifier);
          await t.runAsync(() => notifier.createAccount('Pro'));
          await settle(t);
          await t.tap(find.text('Pro'));
          await t.pump(const Duration(milliseconds: 400));
          expect(find.text('Renommer le compte'), findsOneWidget);
        },
      );
    });

    testWidgets('$id: import prompt', (tester) async {
      await render(
        tester,
        '${id}_prompt',
        preset,
        brightness,
        steps: (c, t) async {
          final notifier = c.read(tikTokArchiveProvider.notifier);
          await t.runAsync(() => notifier.createAccount('Pro'));
          final file = File(
            '${Directory.systemTemp.createTempSync('prompt_').path}/export.json',
          )..writeAsStringSync('{"Likes and Favorites": {}}');
          addTearDown(() => file.parent.deleteSync(recursive: true));
          await t.runAsync(() => notifier.importFromPath(file.path));
          await t.pump(const Duration(milliseconds: 600));
          expect(c.read(tikTokArchiveProvider).pendingImport, isNotNull);
          expect(
            find.text('De quel compte vient cette archive ?'),
            findsOneWidget,
          );
        },
      );
    });

    testWidgets('$id: sync message with the unavailable tally', (tester) async {
      // The notifier words the tally in the language of the settings.
      await prefs.setString('locale', 'fr');
      addTearDown(() => prefs.remove('locale'));
      final cache = Directory.systemTemp.createTempSync('unavailable_cache_');
      addTearDown(() {
        try {
          cache.deleteSync(recursive: true);
        } on FileSystemException {
          // A background write may still hold a file on Windows.
        }
      });
      await render(
        tester,
        '${id}_unavailable',
        preset,
        brightness,
        overrides: [
          tiktokVideoCacheServiceProvider.overrideWith((ref) {
            final service = TikTokVideoCacheService(cacheDirectory: cache);
            ref.onDispose(service.dispose);
            return service;
          }),
          tiktokAvailabilityVerifierFactoryProvider.overrideWith(
            (ref) => () => TikTokAvailabilityVerifier(
              // x0..x5 deleted, x6 private, the rest still online.
              probe: (videoId, url) async {
                final digit = int.parse(videoId.substring(1)) % 10;
                return digit < 6
                    ? TikTokAvailability.deleted
                    : digit == 6
                    ? TikTokAvailability.private
                    : TikTokAvailability.available;
              },
              pause: Duration.zero,
              delay: (d) async {},
            ),
          ),
        ],
        steps: (c, t) async {
          final notifier = c.read(tikTokArchiveProvider.notifier);
          final showcase = createShowcaseArchive();
          final unfiled = [
            for (var i = 0; i < 40; i++)
              TikTokArchiveItem(
                id: 'x$i',
                url: 'https://www.tiktok.com/@/video/x$i',
                date: DateTime(2026, 1, 1),
                isFavorite: true,
                isLiked: false,
              ),
          ];
          await t.runAsync(() async {
            await notifier.debugCommitCatalog(
              c.read(tikTokArchiveProvider).activeAccountId!,
              showcase.copyWith(videos: [...showcase.videos, ...unfiled]),
            );
            await notifier.debugCheckUnavailable();
            notifier.setExtensionSyncResult(
              ok: true,
              message:
                  '2 collections et 4 vidéos synchronisées. '
                  '4 favoris classés dans 2/2 collections · 40 non classés.',
            );
          });
          await t.pump(const Duration(milliseconds: 600));
          expect(find.textContaining('28 introuvables'), findsOneWidget);
        },
      );
    });
  }
}
