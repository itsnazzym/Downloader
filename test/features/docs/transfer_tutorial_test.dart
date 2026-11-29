import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';

import 'docs_test_harness.dart';

Future<void> open(WidgetTester tester, {int step = 1}) async {
  await pumpDocs(
    tester,
    DocsReader(tutorial: docTutorialById('device-transfer')!, onClose: () {}),
  );
  for (var i = 1; i < step; i++) {
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
  }
  await tester.pumpAndSettle();
}

void main() {
  test('device-transfer is registered for both platforms, 4 steps', () {
    final t = docTutorialById('device-transfer')!;
    expect(t.category, DocCategory.devices);
    expect(t.availableOn(DocPlatform.windows), isTrue);
    expect(t.availableOn(DocPlatform.android), isTrue);
    expect(t.steps.length, 4);
  });

  testWidgets('step 1 shows this PC with its QR and the devices list', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('Ce PC'), findsOneWidget);
    expect(find.text('Appareils'), findsOneWidget);
  });

  testWidgets('step 3 shows What to send and the only-new toggle', (
    tester,
  ) async {
    await open(tester, step: 3);
    expect(find.text('Quoi envoyer'), findsOneWidget);
    expect(find.text('Toute la bibliothèque'), findsOneWidget);
    expect(find.text('Envoyer uniquement les nouveautés'), findsOneWidget);
  });

  testWidgets('step 4 shows Send and the incoming transfer to accept', (
    tester,
  ) async {
    await open(tester, step: 4);
    expect(find.text('Envoyer'), findsWidgets);
    expect(find.text('Transfert entrant'), findsOneWidget);
    expect(find.text('Accepter'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
