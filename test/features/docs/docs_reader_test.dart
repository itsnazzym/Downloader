import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/docs_settings_view.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';

import 'docs_test_harness.dart';

DocTutorial fake(
  String id,
  int steps, {
  Set<DocPlatform> platforms = const {DocPlatform.windows, DocPlatform.android},
  DocCategory category = DocCategory.extension,
}) => DocTutorial(
  id: id,
  category: category,
  icon: Icons.link_rounded,
  platforms: platforms,
  title: (_) => 'Tuto $id',
  summary: (_) => 'Résumé $id',
  steps: [
    for (var i = 1; i <= steps; i++)
      DocStep(
        title: (_) => 'Titre $id $i',
        body: (_) => 'Corps $id $i',
        size: DocSceneSize.window,
        scene: (_) => SceneWindow(
          child: Center(
            child: SceneAnchor(name: 'a', child: SceneButton('Bouton $i')),
          ),
        ),
        annotations: const [DocRing('a'), DocBadge('a', 1)],
      ),
  ],
);

final shared = fake('shared', 3);
final winOnly = fake(
  'win',
  4,
  platforms: const {DocPlatform.windows},
  category: DocCategory.advanced,
);

Widget view({String? tutorialId, DocPlatform platform = DocPlatform.windows}) =>
    DocsSettingsView(
      tutorialId: tutorialId,
      tutorials: [shared, winOnly],
      platform: platform,
    );

void main() {
  testWidgets('hub lists tutorials by category on Windows', (tester) async {
    await pumpDocs(tester, view());
    expect(find.text('Tuto shared'), findsOneWidget);
    expect(find.text('Tuto win'), findsOneWidget);
    expect(find.text('3 étapes'), findsOneWidget);
    expect(find.text('4 étapes'), findsOneWidget);
  });

  testWidgets('on a phone the hub carries a Docs title bar', (tester) async {
    await pumpDocs(tester, view(), size: const Size(390, 800));
    expect(find.text('Docs'), findsOneWidget);
    expect(find.text('Tuto shared'), findsOneWidget);
  });

  testWidgets('the reader keeps its own header, without the settings bar', (
    tester,
  ) async {
    await pumpDocs(
      tester,
      view(tutorialId: 'shared'),
      size: const Size(390, 800),
    );
    await tester.pumpAndSettle();
    expect(find.text('Docs'), findsNothing);
    expect(find.text('Étape 1 sur 3'), findsOneWidget);
  });

  testWidgets('hub hides Windows-only tutorials on Android', (tester) async {
    await pumpDocs(tester, view(platform: DocPlatform.android));
    expect(find.text('Tuto shared'), findsOneWidget);
    expect(find.text('Tuto win'), findsNothing);
  });

  testWidgets('a card opens the reader; Next, Previous, dots and Done work', (
    tester,
  ) async {
    await pumpDocs(tester, view());
    await tester.tap(find.text('Tuto shared'));
    await tester.pumpAndSettle();
    expect(find.text('Étape 1 sur 3'), findsOneWidget);
    expect(find.text('Titre shared 1'), findsOneWidget);
    await tester.tap(find.text('Suivant'));
    await tester.pumpAndSettle();
    expect(find.text('Étape 2 sur 3'), findsOneWidget);
    await tester.tap(find.text('Précédent'));
    await tester.pumpAndSettle();
    expect(find.text('Étape 1 sur 3'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('doc-dot-2')));
    await tester.pumpAndSettle();
    expect(find.text('Titre shared 3'), findsOneWidget);
    expect(find.text('Suivant'), findsNothing);
    await tester.tap(find.text('Terminer'));
    await tester.pumpAndSettle();
    expect(find.text('Tuto shared'), findsOneWidget);
    expect(find.text('Étape 3 sur 3'), findsNothing);
  });

  testWidgets('arrow keys step and Escape closes', (tester) async {
    await pumpDocs(tester, view(tutorialId: 'shared'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.text('Étape 2 sur 3'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text('Étape 1 sur 3'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Tuto shared'), findsOneWidget);
  });

  testWidgets('in RTL the left arrow goes forward', (tester) async {
    await pumpDocs(
      tester,
      view(tutorialId: 'shared'),
      locale: const Locale('ar'),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text('Titre shared 2'), findsOneWidget);
  });

  testWidgets('unknown id, or a Windows-only id on Android, shows the hub', (
    tester,
  ) async {
    await pumpDocs(tester, view(tutorialId: 'nope'));
    expect(find.text('Tuto shared'), findsOneWidget);
    await pumpDocs(
      tester,
      view(tutorialId: 'win', platform: DocPlatform.android),
    );
    expect(find.text('Tuto shared'), findsOneWidget);
    expect(find.textContaining('Étape'), findsNothing);
  });

  for (final locale in const [Locale('fr'), Locale('ar')]) {
    testWidgets(
      'hub and reader fit 320 px at text scale 1.5 (${locale.languageCode})',
      (tester) async {
        await pumpDocs(
          tester,
          view(),
          locale: locale,
          size: const Size(320, 640),
          textScale: 1.5,
        );
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('Tuto shared'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
}
