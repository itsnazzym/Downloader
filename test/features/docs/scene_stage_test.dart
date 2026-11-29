import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/doc_annotation_layer.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';

Widget host(
  Widget child, {
  TextDirection dir = TextDirection.ltr,
  bool disableAnimations = false,
  Size size = const Size(480, 300),
}) {
  return MediaQuery(
    data: MediaQueryData(disableAnimations: disableAnimations),
    child: Directionality(
      textDirection: dir,
      child: Center(
        child: SizedBox(width: size.width, height: size.height, child: child),
      ),
    ),
  );
}

Widget rowScene() => Row(
  children: const [
    SceneAnchor(name: 'a', child: SizedBox(width: 100, height: 40)),
    Spacer(),
  ],
);

DocAnnotationLayerState layerState(WidgetTester tester) =>
    tester.state<DocAnnotationLayerState>(find.byType(DocAnnotationLayer));

void main() {
  testWidgets('annotation rects stay in stage space when the stage is scaled', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        SceneStage(
          size: DocSceneSize.window,
          scene: rowScene(),
          annotations: const [DocRing('a', padding: 6)],
        ),
        size: const Size(240, 150),
      ),
    );
    await tester.pump();
    final stageRect = layerState(tester).resolvedRects['a']!;
    expect(stageRect.size, const Size(100, 40));
    final onScreen = tester.getRect(find.byType(SceneAnchor));
    expect(onScreen.width, closeTo(50, 0.5)); // drawn at half scale
  });

  testWidgets('a relayout without rebuilding the anchor is picked up', (
    tester,
  ) async {
    final height = ValueNotifier<double>(0);
    addTearDown(height.dispose);
    await tester.pumpWidget(
      host(
        SceneStage(
          size: DocSceneSize.window,
          scene: Column(
            children: [
              ValueListenableBuilder<double>(
                valueListenable: height,
                builder: (_, h, _) => SizedBox(height: h),
              ),
              const SceneAnchor(
                name: 'a',
                child: SizedBox(width: 50, height: 20),
              ),
            ],
          ),
          annotations: const [DocRing('a')],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(layerState(tester).resolvedRects['a']!.top, 0);
    height.value = 80;
    await tester.pumpAndSettle();
    expect(layerState(tester).resolvedRects['a']!.top, 80);
  });

  testWidgets('RTL puts the first row child, and its badge, on the right', (
    tester,
  ) async {
    Future<Rect> rectFor(TextDirection dir) async {
      await tester.pumpWidget(
        host(
          SceneStage(
            size: DocSceneSize.window,
            scene: rowScene(),
            annotations: const [DocBadge('a', 1)],
          ),
          dir: dir,
        ),
      );
      await tester.pump();
      return layerState(tester).resolvedRects['a']!;
    }

    final ltr = await rectFor(TextDirection.ltr);
    final rtl = await rectFor(TextDirection.rtl);
    expect(ltr.center.dx, lessThan(240));
    expect(rtl.center.dx, greaterThan(240));
    final ltrBadge = badgeCenterFor(ltr, TextDirection.ltr);
    final rtlBadge = badgeCenterFor(rtl, TextDirection.rtl);
    expect(ltrBadge.dx, closeTo(ltr.right, 0.01));
    expect(rtlBadge.dx, closeTo(rtl.left, 0.01));
  });

  testWidgets('reduced animations show the annotations at once', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        SceneStage(
          size: DocSceneSize.window,
          scene: rowScene(),
          annotations: const [DocRing('a')],
        ),
        disableAnimations: true,
      ),
    );
    await tester.pump();
    expect(layerState(tester).progress, 1);
    await tester.pumpAndSettle();
  });

  testWidgets('animations are finite and end at 1', (tester) async {
    await tester.pumpWidget(
      host(
        SceneStage(
          size: DocSceneSize.window,
          scene: rowScene(),
          annotations: const [DocRing('a'), DocBadge('a', 1)],
        ),
      ),
    );
    await tester.pump();
    expect(layerState(tester).progress, lessThan(1));
    await tester.pumpAndSettle();
    expect(layerState(tester).progress, 1);
  });

  testWidgets('an unknown anchor asserts in debug', (tester) async {
    await tester.pumpWidget(
      host(
        SceneStage(
          size: DocSceneSize.window,
          scene: rowScene(),
          annotations: const [DocRing('missing')],
        ),
        disableAnimations: true,
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isA<AssertionError>());
  });

  testWidgets('tilt is only wired when animations are enabled', (tester) async {
    await tester.pumpWidget(
      host(const PerspectiveTilt(child: SizedBox(width: 10, height: 10))),
    );
    expect(
      find.descendant(
        of: find.byType(PerspectiveTilt),
        matching: find.byType(MouseRegion),
      ),
      findsWidgets,
    );
    await tester.pumpWidget(
      host(
        const PerspectiveTilt(child: SizedBox(width: 10, height: 10)),
        disableAnimations: true,
      ),
    );
    expect(
      find.descendant(
        of: find.byType(PerspectiveTilt),
        matching: find.byType(MouseRegion),
      ),
      findsNothing,
    );
  });
}
