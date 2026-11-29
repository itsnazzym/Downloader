// Every design lists « Docs » in its settings sections and renders the Docs
// page for /settings/docs; the Android hub has a Docs row.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/core/ui/settings/settings_hub_view.dart';
import 'package:tapload/features/docs/presentation/docs_settings_view.dart';
import 'package:tapload/features/onboarding/data/onboarding_store.dart';

import '../../visual/visual_fakes.dart';
import '../../visual/visual_harness.dart';
import 'docs_app_harness.dart';

final docsLabel = find.textContaining(RegExp('docs', caseSensitive: false));

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await setUpVisualEnvironment();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingStore.prefsKey, true);
  });

  tearDown(() => PlatformInfo.debugForceMobile = null);

  for (final preset in ThemePresets.all) {
    testWidgets(
      '${preset.id}: /settings/docs renders and the section is listed',
      (tester) async {
        // On another section the page does not say "Docs" itself: only the
        // design's section list can.
        final (_, router) = await pumpFullApp(
          tester,
          '/settings/advanced',
          preset: preset,
        );
        expect(find.byType(DocsSettingsView), findsNothing);
        // Pastille keeps its less-used sections in a « more » menu.
        if (preset.id == 'pastille') {
          await tester.tap(find.byIcon(Icons.more_horiz_rounded));
          await tester.pump(const Duration(milliseconds: 400));
        }
        expect(docsLabel, findsWidgets);
        if (preset.id == 'pastille') {
          await tester.tapAt(const Offset(5, 5));
          await tester.pump(const Duration(milliseconds: 400));
        }
        router.go('/settings/docs');
        await settle(tester);
        expect(find.byType(DocsSettingsView), findsOneWidget);
        expect(docsLabel, findsWidgets);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('the Android settings hub has a Docs row', (tester) async {
    tester.view.physicalSize = const Size(390, 844) * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    PlatformInfo.debugForceMobile = true;
    await tester.pumpWidget(
      VisualApp(
        boundaryKey: GlobalKey(),
        router: buildRouter(
          initialLocation: '/settings',
          pages: {'/settings': () => const AdaptiveSettingsHome()},
        ),
        overrides: [...baseOverrides()],
      ),
    );
    await settle(tester);
    expect(docsLabel, findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
