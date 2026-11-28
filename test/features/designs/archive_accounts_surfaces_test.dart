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
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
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
  }
}
