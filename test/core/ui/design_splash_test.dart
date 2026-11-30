import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tapload/core/theme/app_theme.dart';
import 'package:tapload/core/theme/design_spec.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/core/theme/theme_resolver.dart';
import 'package:tapload/core/ui/setup/design_splash.dart';
import 'package:tapload/l10n/app_localizations.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> frames(WidgetTester tester, int ms) async {
    for (var t = 0; t < ms; t += 16) {
      await tester.pump(const Duration(milliseconds: 16));
    }
  }

  Widget app(ThemePreset preset, Widget child, {bool reduceMotion = false}) =>
      MaterialApp(
        theme: AppTheme.fromPalette(
          ThemeResolver.forBrightness(preset, Brightness.dark),
          DesignSpec.forId(preset.id).brightness ?? Brightness.dark,
        ),
        locale: const Locale('fr'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(1000, 720),
            disableAnimations: reduceMotion,
          ),
          child: child,
        ),
      );

  for (final preset in ThemePresets.all) {
    testWidgets('${preset.id}: plays its intro in full, then exits', (
      tester,
    ) async {
      var done = false;
      await tester.pumpWidget(
        app(
          preset,
          DesignSplash(
            progress: 1,
            status: 'Chargement',
            exiting: true, // ready from the start: the intro still plays
            onDone: () => done = true,
            action: const Text('Continuer quand même'),
          ),
        ),
      );
      expect(find.text('Continuer quand même'), findsOneWidget);

      await frames(tester, 1500);
      expect(done, isFalse, reason: 'the intro is the minimum time');

      await frames(tester, 900);
      expect(done, isTrue);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('holds the pointer until its exit starts', (tester) async {
    var taps = 0;
    Widget page(bool exiting) => app(
      ThemePresets.signal,
      Stack(
        children: [
          Center(
            child: TextButton(
              onPressed: () => taps++,
              child: const Text('shell'),
            ),
          ),
          DesignSplash(
            progress: 1,
            status: 'Chargement',
            exiting: exiting,
            onDone: () {},
          ),
        ],
      ),
    );
    await tester.pumpWidget(page(false));
    await frames(tester, 2000);
    await tester.tap(find.text('shell'), warnIfMissed: false);
    expect(taps, 0, reason: 'the shell is hidden under the splash');

    await tester.pumpWidget(page(true));
    await frames(tester, 100);
    await tester.tap(find.text('shell'), warnIfMissed: false);
    expect(taps, 1);
  });

  testWidgets('reduced motion skips the intro and fades out', (tester) async {
    var done = false;
    await tester.pumpWidget(
      app(
        ThemePresets.signal,
        DesignSplash(
          progress: 1,
          status: 'Chargement',
          exiting: true,
          onDone: () => done = true,
        ),
        reduceMotion: true,
      ),
    );
    await frames(tester, 500);
    expect(done, isTrue);
  });

  testWidgets('waits for the warm-up after the intro', (tester) async {
    var done = false;
    Widget splash(bool exiting) => app(
      ThemePresets.oled,
      DesignSplash(
        progress: 0.4,
        status: 'Chargement',
        exiting: exiting,
        onDone: () => done = true,
      ),
    );
    await tester.pumpWidget(splash(false));
    await frames(tester, 4000);
    expect(done, isFalse);

    await tester.pumpWidget(splash(true));
    await frames(tester, 700);
    expect(done, isTrue);
  });
}
