// Renders the Docs hub (in the real app shell of a design) and every step of
// every tutorial (in a bare themed app) to build/visual/docs_*.png, to check
// by eye. Like the other visual tests it fails only on a crash.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';
import 'package:tapload/features/onboarding/data/onboarding_store.dart';
import 'package:tapload/l10n/app_localizations.dart';

import '../../visual/visual_harness.dart';
import '../docs/docs_app_harness.dart';
import '../docs/docs_test_harness.dart';

const _presets = ['porcelaine', 'terminal'];

/// The other designs get the hub and the second step of every tutorial.
final _others = [
  for (final p in ThemePresets.all)
    if (!_presets.contains(p.id)) p.id,
];
const _locales = [Locale('fr'), Locale('ar')];

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await setUpVisualEnvironment();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingStore.prefsKey, true);
  });

  tearDown(() => PlatformInfo.debugForceMobile = null);

  for (final id in _others) {
    final preset = ThemePresets.getById(id);
    testWidgets('overview: $id fr', (tester) async {
      final (key, _) = await pumpFullApp(
        tester,
        '/settings/docs',
        preset: preset,
      );
      final out = await capture(tester, key, 'docs_hub_${id}_fr');
      // ignore: avoid_print
      print('[docs] hub $id fr -> $out');
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('step 2 of every tutorial: $id fr', (tester) async {
      for (final t in docTutorials) {
        final key = GlobalKey();
        await pumpDocs(
          tester,
          RepaintBoundary(
            key: key,
            child: ColoredBox(
              color: preset.background,
              child: DocsReader(
                key: ValueKey(t.id),
                tutorial: t,
                onClose: () {},
              ),
            ),
          ),
          preset: preset,
          size: const Size(1000, 820),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.text(lookupAppLocalizations(const Locale('fr')).docsNext),
        );
        await tester.pumpAndSettle();
        final out = await capture(tester, key, 'docs_${t.id}_${id}_fr_2');
        // ignore: avoid_print
        print('[docs] ${t.id} step 2 $id fr -> $out');
      }
    });
  }

  for (final id in _presets) {
    final preset = ThemePresets.getById(id);
    for (final locale in _locales) {
      final code = locale.languageCode;
      testWidgets('hub: $id $code', (tester) async {
        final (key, _) = await pumpFullApp(
          tester,
          '/settings/docs',
          preset: preset,
          locale: locale,
        );
        final out = await capture(tester, key, 'docs_hub_${id}_$code');
        // ignore: avoid_print
        print('[docs] hub $id $code -> $out');
        await tester.pumpWidget(const SizedBox());
      });

      testWidgets('steps: $id $code', (tester) async {
        for (final t in docTutorials) {
          final key = GlobalKey();
          await pumpDocs(
            tester,
            RepaintBoundary(
              key: key,
              child: ColoredBox(
                color: preset.background,
                child: DocsReader(
                  key: ValueKey(t.id),
                  tutorial: t,
                  onClose: () {},
                ),
              ),
            ),
            preset: preset,
            locale: locale,
            size: const Size(1000, 820),
          );
          final next = lookupAppLocalizations(locale).docsNext;
          for (var i = 0; i < t.steps.length; i++) {
            await tester.pumpAndSettle();
            final out = await capture(
              tester,
              key,
              'docs_${t.id}_${id}_${code}_${i + 1}',
            );
            // ignore: avoid_print
            print('[docs] ${t.id} step ${i + 1} $id $code -> $out');
            if (i < t.steps.length - 1) await tester.tap(find.text(next));
          }
        }
      });
    }
  }
}
