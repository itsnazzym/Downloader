// Renders each design's start-up splash over its real desktop shell to
// build/visual/splash_<design>_<step>.png, frame by frame (intro, wait,
// exit, landed), so the seed's landing can be checked by eye. Like the other
// visual tests it never compares pixels: it writes images and fails only on
// a crash.
//
//   flutter test test/visual/splash_screens_test.dart --no-pub
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/core/services/download_stats_service.dart';
import 'package:tapload/core/setup/dependency_bootstrap_provider.dart';
import 'package:tapload/core/theme/app_theme.dart';
import 'package:tapload/core/theme/design_spec.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/core/theme/theme_resolver.dart';
import 'package:tapload/core/ui/app_shell.dart';
import 'package:tapload/core/ui/setup/design_splash.dart';
import 'package:tapload/features/designs/signal/signal_home.dart';
import 'package:tapload/features/downloader/presentation/providers/downloader_provider.dart';
import 'package:tapload/features/downloader/presentation/views/download_view.dart';
import 'package:tapload/features/onboarding/data/onboarding_store.dart';
import 'package:tapload/l10n/app_localizations.dart';

import 'visual_fakes.dart';
import 'visual_harness.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await setUpVisualEnvironment();
    await prefs.setBool(OnboardingStore.prefsKey, true);
  });

  tearDown(() => PlatformInfo.debugForceMobile = null);

  // Every design at the canvas size, then the centred docks on a wider
  // English window and iOS in light mode (anchors, label widths, palette).
  final cases = [
    for (final preset in ThemePresets.all)
      (preset, const Size(1000, 720), 'fr', Brightness.dark, preset.id),
    (
      ThemePresets.porcelaine,
      const Size(1440, 900),
      'en',
      Brightness.dark,
      'porcelaine_wide_en',
    ),
    (
      ThemePresets.pastille,
      const Size(1440, 900),
      'en',
      Brightness.dark,
      'pastille_wide_en',
    ),
    (
      ThemePresets.ios,
      const Size(1000, 720),
      'fr',
      Brightness.light,
      'ios_light',
    ),
  ];
  for (final (preset, size, locale, brightness, name) in cases) {
    testWidgets('splash $name', (tester) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      PlatformInfo.debugForceMobile = false;

      final show = ValueNotifier(false);
      final exiting = ValueNotifier(false);
      final progress = ValueNotifier(0.2);
      final data = sampleDownloads();
      final key = GlobalKey();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...baseOverrides(),
            dependencyBootstrapProvider.overrideWith(
              (ref) => DependencyBootstrapNotifier.ready(),
            ),
            downloaderRepositoryProvider.overrideWith(
              (ref) => FakeDownloaderRepository(data),
            ),
            persistenceServiceProvider.overrideWith((ref) => FakePersistence()),
            downloadListProvider.overrideWith(
              (ref) => PinnedDownloadList(
                ref.read(downloaderRepositoryProvider),
                ref,
                data,
              ),
            ),
            downloadStatsProvider.overrideWith((ref) => FakeStatsNotifier()),
            designFreeSpaceProvider.overrideWith(
              (ref) async => 412 * 1024 * 1024 * 1024,
            ),
          ],
          child: RepaintBoundary(
            key: key,
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              locale: Locale(locale),
              theme: AppTheme.fromPalette(
                ThemeResolver.forBrightness(preset, brightness),
                DesignSpec.forId(preset.id).brightness ?? brightness,
              ),
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: GoRouter(
                initialLocation: '/',
                routes: [
                  ShellRoute(
                    builder: (context, state, child) => AppShell(child: child),
                    routes: [
                      GoRoute(
                        path: '/',
                        pageBuilder: (context, state) =>
                            const NoTransitionPage(child: DownloadView()),
                      ),
                    ],
                  ),
                ],
              ),
              builder: (context, child) => Stack(
                fit: StackFit.expand,
                children: [
                  child!,
                  ListenableBuilder(
                    listenable: Listenable.merge([show, exiting, progress]),
                    builder: (context, _) => show.value
                        ? DesignSplash(
                            progress: progress.value,
                            status:
                                'Vérification de yt-dlp, ffmpeg et moteur '
                                'vidéo natif',
                            exiting: exiting.value,
                            onDone: () => show.value = false,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await settle(tester);

      Future<void> shot(String step) async {
        final path = await capture(tester, key, 'splash_${name}_$step');
        // ignore: avoid_print
        print('[splash] $name $step -> $path');
      }

      // Real frames: an animation started in a frame only advances on the
      // frames after it.
      Future<void> at(Duration d) async {
        for (var ms = 0; ms < d.inMilliseconds; ms += 16) {
          await tester.pump(const Duration(milliseconds: 16));
        }
      }

      show.value = true;
      await tester.pump();
      await at(const Duration(milliseconds: 250));
      await shot('a_0250');
      await at(const Duration(milliseconds: 450));
      await shot('b_0700');
      progress.value = 0.6;
      await at(const Duration(milliseconds: 900));
      await shot('c_1600');
      exiting.value = true;
      await tester.pump();
      await at(const Duration(milliseconds: 150));
      await shot('d_exit150');
      await at(const Duration(milliseconds: 200));
      await shot('e_exit350');
      await at(const Duration(milliseconds: 300));
      await tester.pump();
      await shot('f_shell');
      expect(show.value, isFalse, reason: 'the splash removed itself');
      await tester.pumpWidget(const SizedBox());
    });
  }
}
