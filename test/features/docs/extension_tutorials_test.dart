import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';

import 'docs_test_harness.dart';

Future<void> open(WidgetTester tester, String id, {int step = 1}) async {
  await pumpDocs(
    tester,
    DocsReader(tutorial: docTutorialById(id)!, onClose: () {}),
  );
  for (var i = 1; i < step; i++) {
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
  }
  await tester.pumpAndSettle();
}

void main() {
  test('install-extension and extension-panel are registered', () {
    for (final id in const ['install-extension', 'extension-panel']) {
      final t = docTutorialById(id);
      expect(t, isNotNull, reason: id);
      expect(t!.category, DocCategory.extension);
      expect(t.availableOn(DocPlatform.windows), isTrue);
      expect(t.availableOn(DocPlatform.android), isFalse);
      expect(t.steps.length, 4);
    }
  });

  testWidgets('install step 1 offers Chrome and Firefox install buttons', (
    tester,
  ) async {
    await open(tester, 'install-extension');
    expect(find.text('Installer dans Chrome'), findsOneWidget);
    expect(find.text('Installer dans Firefox'), findsOneWidget);
  });

  testWidgets('install step 3 shows developer mode and Load unpacked', (
    tester,
  ) async {
    await open(tester, 'install-extension', step: 3);
    expect(find.text('Mode développeur'), findsOneWidget);
    expect(find.text('Charger l’extension non empaquetée'), findsOneWidget);
  });

  testWidgets('panel step 1 shows the Open video panel button', (tester) async {
    await open(tester, 'extension-panel');
    expect(find.text('Ouvrir le panneau vidéo'), findsOneWidget);
  });

  testWidgets('panel step 3 shows Send selection', (tester) async {
    await open(tester, 'extension-panel', step: 3);
    expect(find.text('Envoyer la sélection'), findsOneWidget);
  });
}
