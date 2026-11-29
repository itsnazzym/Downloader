import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/theme/app_theme.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/l10n/app_localizations.dart';

/// A bare MaterialApp in [preset] and [locale] around [home]; no fonts are
/// downloaded (`useGoogleFonts: false`).
Widget docsApp(
  Widget home, {
  ThemePreset preset = ThemePresets.signal,
  Locale locale = const Locale('fr'),
  double textScale = 1,
  bool disableAnimations = false,
}) {
  final dark = preset.background.computeLuminance() < 0.5;
  return ProviderScope(
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: AppTheme.fromPalette(
        preset,
        dark ? Brightness.dark : Brightness.light,
        useGoogleFonts: false,
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
          disableAnimations: disableAnimations,
        ),
        child: child!,
      ),
      home: Scaffold(body: home),
    ),
  );
}

Future<void> pumpDocs(
  WidgetTester tester,
  Widget home, {
  ThemePreset preset = ThemePresets.signal,
  Locale locale = const Locale('fr'),
  Size size = const Size(1000, 800),
  double textScale = 1,
  bool disableAnimations = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    docsApp(
      home,
      preset: preset,
      locale: locale,
      textScale: textScale,
      disableAnimations: disableAnimations,
    ),
  );
  await tester.pump();
}
