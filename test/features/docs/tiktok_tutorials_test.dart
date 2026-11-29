import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';

import 'docs_test_harness.dart';

Future<void> open(
  WidgetTester tester,
  String id, {
  int step = 1,
  Size size = const Size(1000, 800),
}) async {
  await pumpDocs(
    tester,
    DocsReader(tutorial: docTutorialById(id)!, onClose: () {}),
    size: size,
  );
  for (var i = 1; i < step; i++) {
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
  }
  await tester.pumpAndSettle();
}

void main() {
  test('the three TikTok tutorials are registered', () {
    final import = docTutorialById('tiktok-import')!;
    final accounts = docTutorialById('tiktok-accounts')!;
    final sync = docTutorialById('tiktok-sync')!;
    for (final t in [import, accounts, sync]) {
      expect(t.category, DocCategory.tiktok);
      expect(t.availableOn(DocPlatform.windows), isTrue);
    }
    expect(import.availableOn(DocPlatform.android), isTrue);
    expect(accounts.availableOn(DocPlatform.android), isTrue);
    expect(sync.availableOn(DocPlatform.android), isFalse);
    expect(import.steps.length, 3);
    expect(accounts.steps.length, 4);
    expect(sync.steps.length, 4);
  });

  testWidgets('import step 3 shows the account prompt', (tester) async {
    await open(tester, 'tiktok-import', step: 3);
    expect(find.text('De quel compte vient cette archive ?'), findsOneWidget);
    expect(find.text('Nouveau compte'), findsOneWidget);
  });

  testWidgets('accounts step 2 shows a selector with two accounts', (
    tester,
  ) async {
    await open(tester, 'tiktok-accounts', step: 2);
    expect(find.text('Mon compte'), findsWidgets);
    expect(find.text('Pro'), findsWidgets);
  });

  testWidgets('accounts step 3 lists rename, delete and new', (tester) async {
    await open(tester, 'tiktok-accounts', step: 3);
    expect(find.text('Renommer le compte'), findsOneWidget);
    expect(find.text('Supprimer le compte'), findsOneWidget);
    expect(find.text('Nouveau compte'), findsOneWidget);
  });

  testWidgets('accounts step 4 shows Forget @handle', (tester) async {
    await open(tester, 'tiktok-accounts', step: 4);
    expect(find.text('Oublier @ana'), findsOneWidget);
  });

  testWidgets('sync step 3 shows the sync button', (tester) async {
    await open(tester, 'tiktok-sync', step: 3);
    expect(find.text('Synchroniser mes collections'), findsOneWidget);
  });

  testWidgets('import and accounts tutorials fit a phone-sized view', (
    tester,
  ) async {
    for (final id in const ['tiktok-import', 'tiktok-accounts']) {
      await open(tester, id, size: const Size(390, 844));
      expect(tester.takeException(), isNull, reason: id);
    }
  });
}
