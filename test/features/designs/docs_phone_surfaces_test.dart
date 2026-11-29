// The Docs on a phone (Android layout: the OLED mobile shell): hub and a few
// steps with the phone-framed scenes, to build/visual/docs_phone_*.png.
// Separate file so the catalog is first built with the mobile layout forced.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/features/docs/presentation/docs_settings_view.dart';
import 'package:tapload/features/onboarding/data/onboarding_store.dart';

import '../../visual/visual_harness.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await setUpVisualEnvironment();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingStore.prefsKey, true);
    PlatformInfo.debugForceMobile = true;
  });

  tearDownAll(() => PlatformInfo.debugForceMobile = null);

  Future<GlobalKey> open(WidgetTester tester, String? id, int step) async {
    tester.view.physicalSize = const Size(390, 844) * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final key = GlobalKey();
    await tester.pumpWidget(
      VisualApp(
        boundaryKey: key,
        router: buildRouter(
          initialLocation: '/settings/docs',
          pages: {'/settings/docs': () => DocsSettingsView(tutorialId: id)},
        ),
        overrides: baseOverrides(),
      ),
    );
    await settle(tester);
    for (var i = 1; i < step; i++) {
      await tester.tap(find.text('Suivant'));
      await tester.pumpAndSettle();
    }
    await tester.pump(const Duration(seconds: 1));
    return key;
  }

  for (final (id, step) in const [
    (null, 1),
    ('tiktok-import', 3),
    ('tiktok-accounts', 2),
    ('device-transfer', 1),
  ]) {
    testWidgets('phone: ${id ?? 'hub'} step $step', (tester) async {
      final key = await open(tester, id, step);
      expect(tester.takeException(), isNull);
      final out = await capture(tester, key, 'docs_phone_${id ?? 'hub'}_$step');
      // ignore: avoid_print
      print('[docs] phone ${id ?? 'hub'} $step -> $out');
      await tester.pumpWidget(const SizedBox());
    });
  }
}
