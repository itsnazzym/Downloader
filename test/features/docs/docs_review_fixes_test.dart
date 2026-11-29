// Regression tests for the findings of the whole-branch review.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/core/ui/mobile/back_navigation.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';
import 'package:tapload/features/docs/presentation/docs_settings_view.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/app_localizations.dart';

import 'docs_test_harness.dart';

String en(String Function(AppLocalizations) f) =>
    f(lookupAppLocalizations(const Locale('en')));

void main() {
  group('copy matches the app', () {
    test('Always deny is not described as a 24-hour block', () {
      final step3 = docTutorialById('pair-extension')!.steps[2];
      for (final code in const ['en', 'fr', 'ar']) {
        final body = step3.body(lookupAppLocalizations(Locale(code)));
        expect(body, isNot(contains('24')), reason: code);
      }
      expect(
        en(docTutorialById('pair-extension')!.steps[2].body),
        contains('Unblock'),
      );
    });

    test('revoking mentions the 10-minute pause', () {
      final body = en(docTutorialById('pair-extension')!.steps[3].body);
      expect(body, contains('10 minutes'));
    });

    test('Tor summary does not promise to hide the whole connection', () {
      expect(
        en(docTutorialById('tor-proxy')!.summary),
        isNot(contains('Hide')),
      );
    });

    test('smart organizer rule form points to the folder button', () {
      final body = en(docTutorialById('smart-organizer')!.steps[1].body);
      expect(body, contains('folder button'));
    });
  });

  group('reader behaviour', () {
    testWidgets('Android Back closes the open tutorial before leaving Docs', (
      tester,
    ) async {
      await pumpDocs(
        tester,
        const DocsSettingsView(tutorialId: 'tiktok-import'),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Étape'), findsOneWidget);
      final container = ProviderScope.containerOf(
        tester.element(find.byType(DocsSettingsView)),
      );
      final back = container.read(backInterceptorsProvider);
      expect(await back.handle(), isTrue);
      await tester.pumpAndSettle();
      expect(find.textContaining('Étape'), findsNothing);
      expect(await back.handle(), isFalse); // the hub lets Back through
    });

    testWidgets('the right arrow on the last step does not close the reader', (
      tester,
    ) async {
      final t = docTutorialById('tiktok-import')!;
      await pumpDocs(
        tester,
        DocsReader(tutorial: t, onClose: () => fail('closed')),
      );
      await tester.pumpAndSettle();
      for (var i = 0; i < t.steps.length + 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }
      expect(
        find.text('Étape ${t.steps.length} sur ${t.steps.length}'),
        findsOneWidget,
      );
    });

    testWidgets('progress dots are buttons with a step label', (tester) async {
      final handle = tester.ensureSemantics();
      final t = docTutorialById('tiktok-import')!;
      await pumpDocs(tester, DocsReader(tutorial: t, onClose: () {}));
      await tester.pumpAndSettle();
      final node = tester.getSemantics(find.byKey(const ValueKey('doc-dot-1')));
      expect(node.label, 'Étape 2 sur 3');
      handle.dispose();
    });

    testWidgets('the scene is a picture: hidden from screen readers', (
      tester,
    ) async {
      final t = docTutorialById('pair-extension')!;
      await pumpDocs(tester, DocsReader(tutorial: t, onClose: () {}));
      await tester.pumpAndSettle();
      expect(
        find.ancestor(
          of: find.byType(SceneStage),
          matching: find.byType(ExcludeSemantics),
        ),
        findsWidgets,
      );
    });

    testWidgets('on Windows the import scene uses the desktop button label', (
      tester,
    ) async {
      final t = docTutorialById('tiktok-import')!;
      await pumpDocs(tester, DocsReader(tutorial: t, onClose: () {}));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Suivant'));
      await tester.pumpAndSettle();
      expect(find.text('Choisir un fichier JSON'), findsOneWidget);
    });
  });

  group('every real step fits a 320 px phone at text scale 1.5', () {
    for (final locale in const [Locale('fr'), Locale('en'), Locale('ar')]) {
      testWidgets(locale.languageCode, (tester) async {
        for (final t in docTutorials) {
          await pumpDocs(
            tester,
            DocsReader(key: ValueKey(t.id), tutorial: t, onClose: () {}),
            preset: ThemePresets.porcelaine,
            locale: locale,
            size: const Size(320, 640),
            textScale: 1.5,
          );
          final next = lookupAppLocalizations(locale).docsNext;
          for (var i = 0; i < t.steps.length; i++) {
            await tester.pumpAndSettle();
            expect(
              tester.takeException(),
              isNull,
              reason: '${t.id} step ${i + 1}',
            );
            if (i < t.steps.length - 1) await tester.tap(find.text(next));
          }
        }
      });
    }
  });
}
