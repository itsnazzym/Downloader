import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';

import 'docs_test_harness.dart';

void main() {
  for (final preset in ThemePresets.all) {
    for (final locale in const [Locale('fr'), Locale('ar')]) {
      testWidgets(
        'kit pieces draw without errors: ${preset.id} ${locale.languageCode}',
        (tester) async {
          await pumpDocs(
            tester,
            Column(
              children: [
                SizedBox(
                  width: 480,
                  height: 300,
                  child: SceneStage(
                    size: DocSceneSize.window,
                    annotations: const [],
                    scene: SceneWindow(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SceneRow(
                            title: 'Chrome',
                            subtitle: 'Connecté',
                            leading: Icon(Icons.public, size: 18),
                            trailing: SceneToggle(),
                          ),
                          const SizedBox(height: 8),
                          const SceneCard(child: Text('Carte')),
                          const SizedBox(height: 8),
                          Row(
                            children: const [
                              SceneButton('Autoriser'),
                              SizedBox(width: 8),
                              SceneButton('Refuser', primary: false),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 260,
                  height: 300,
                  child: SceneStage(
                    size: DocSceneSize.phone,
                    annotations: const [],
                    scene: const ScenePhone(child: Center(child: SceneQr())),
                  ),
                ),
                SizedBox(
                  width: 180,
                  height: 270,
                  child: SceneStage(
                    size: DocSceneSize.popup,
                    annotations: const [],
                    scene: const ScenePopup(
                      child: Center(child: SceneCode('0042')),
                    ),
                  ),
                ),
              ],
            ),
            preset: preset,
            locale: locale,
            size: const Size(1000, 1200),
          );
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets('SceneCode stays left-to-right inside an RTL parent', (
    tester,
  ) async {
    await pumpDocs(
      tester,
      const Center(child: SceneCode('0042')),
      locale: const Locale('ar'),
    );
    final first = tester.getTopLeft(find.text('0').first).dx;
    final four = tester.getTopLeft(find.text('4')).dx;
    final two = tester.getTopLeft(find.text('2')).dx;
    expect(first, lessThan(four));
    expect(four, lessThan(two));
  });
}
