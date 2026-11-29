import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/docs_reader.dart';

import 'docs_test_harness.dart';

void main() {
  test('pair-extension is registered, Windows only, 4 steps', () {
    final t = docTutorialById('pair-extension');
    expect(t, isNotNull);
    expect(t!.availableOn(DocPlatform.windows), isTrue);
    expect(t.availableOn(DocPlatform.android), isFalse);
    expect(t.steps.length, 4);
  });

  testWidgets('step 1 shows the code 0042, left to right even in Arabic', (
    tester,
  ) async {
    final t = docTutorialById('pair-extension')!;
    await pumpDocs(
      tester,
      DocsReader(tutorial: t, onClose: () {}),
      locale: const Locale('ar'),
    );
    await tester.pumpAndSettle();
    final zero = tester.getTopLeft(find.text('0').first).dx;
    final four = tester.getTopLeft(find.text('4')).dx;
    final two = tester.getTopLeft(find.text('2')).dx;
    expect(zero, lessThan(four));
    expect(four, lessThan(two));
    expect(find.text('0042'), findsNothing); // one box per digit
  });

  testWidgets('step 3 offers Allow, Deny and Always deny', (tester) async {
    final t = docTutorialById('pair-extension')!;
    await pumpDocs(tester, DocsReader(tutorial: t, onClose: () {}));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Autoriser'), findsWidgets);
    expect(find.text('Refuser'), findsWidgets);
    expect(find.text('Toujours refuser'), findsWidgets);
  });
}
