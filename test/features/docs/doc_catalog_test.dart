// Integrity of every registered tutorial: copy in fr / en / ar, 3-5 steps,
// unique ids, and each step's scene and annotations build (an annotation that
// names a missing anchor asserts in debug, which fails here).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';
import 'package:tapload/l10n/app_localizations.dart';

import 'docs_test_harness.dart';

void main() {
  test('the catalog is not empty and ids are unique', () {
    expect(docTutorials, isNotEmpty);
    final ids = docTutorials.map((t) => t.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test('every tutorial has 3 to 5 steps', () {
    for (final t in docTutorials) {
      expect(t.steps.length, inInclusiveRange(3, 5), reason: t.id);
    }
  });

  test('every text exists in fr, en and ar, and ar differs from en', () {
    final en = lookupAppLocalizations(const Locale('en'));
    for (final code in const ['fr', 'en', 'ar']) {
      final l10n = lookupAppLocalizations(Locale(code));
      for (final t in docTutorials) {
        final texts = <String>[
          t.title(l10n),
          t.summary(l10n),
          for (final s in t.steps) ...[s.title(l10n), s.body(l10n)],
        ];
        for (final text in texts) {
          expect(text.trim(), isNotEmpty, reason: '${t.id} $code');
        }
        if (code == 'ar') {
          final enTexts = <String>[
            t.title(en),
            t.summary(en),
            for (final s in t.steps) ...[s.title(en), s.body(en)],
          ];
          for (var i = 0; i < texts.length; i++) {
            expect(texts[i], isNot(enTexts[i]), reason: '${t.id} ar #$i');
          }
        }
      }
    }
  });

  for (final preset in const [ThemePresets.signal, ThemePresets.porcelaine]) {
    for (final locale in const [Locale('fr'), Locale('ar')]) {
      testWidgets('every step builds: ${preset.id} ${locale.languageCode}', (
        tester,
      ) async {
        for (final t in docTutorials) {
          await pumpDocs(
            tester,
            DocsReader(key: ValueKey(t.id), tutorial: t, onClose: () {}),
            preset: preset,
            locale: locale,
          );
          for (var i = 0; i < t.steps.length; i++) {
            await tester.pumpAndSettle();
            expect(
              tester.takeException(),
              isNull,
              reason: '${t.id} step ${i + 1}',
            );
            if (i < t.steps.length - 1) {
              await tester.tap(
                find.text(lookupAppLocalizations(locale).docsNext),
              );
            }
          }
        }
      });
    }
  }
}
