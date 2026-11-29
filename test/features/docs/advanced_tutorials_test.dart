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
  test('tor-proxy and smart-organizer are registered, Windows only', () {
    final tor = docTutorialById('tor-proxy')!;
    final smart = docTutorialById('smart-organizer')!;
    for (final t in [tor, smart]) {
      expect(t.category, DocCategory.advanced);
      expect(t.availableOn(DocPlatform.windows), isTrue);
      expect(t.availableOn(DocPlatform.android), isFalse);
    }
    expect(tor.steps.length, 3);
    expect(smart.steps.length, 4);
  });

  testWidgets('tor step 1 shows the Use a proxy switch', (tester) async {
    await open(tester, 'tor-proxy');
    expect(find.text('Utiliser un proxy'), findsOneWidget);
  });

  testWidgets('tor step 2 shows the ready status', (tester) async {
    await open(tester, 'tor-proxy', step: 2);
    expect(find.text('Tor est prêt sur 127.0.0.1:9050'), findsOneWidget);
  });

  testWidgets('tor step 3 shows the unavailable status', (tester) async {
    await open(tester, 'tor-proxy', step: 3);
    expect(find.text('Tor est indisponible'), findsOneWidget);
  });

  testWidgets('smart step 2 shows the new-rule form', (tester) async {
    await open(tester, 'smart-organizer', step: 2);
    expect(find.text('Nouvelle règle'), findsOneWidget);
    expect(find.text('Nom'), findsOneWidget);
  });

  testWidgets('smart step 4 shows smart guess and existing files', (
    tester,
  ) async {
    await open(tester, 'smart-organizer', step: 4);
    expect(find.text('Détection intelligente (IA)'), findsOneWidget);
    expect(find.text('Organiser les fichiers existants'), findsOneWidget);
  });
}
