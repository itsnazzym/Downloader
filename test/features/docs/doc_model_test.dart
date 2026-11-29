import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/theme/theme_presets.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/doc_marker.dart';

void main() {
  test('contrastRatio follows WCAG for white on black', () {
    expect(contrastRatio(Colors.white, Colors.black), closeTo(21, 0.01));
  });

  test(
    'docMarkerColor reaches 3:1 on surface and background of every preset',
    () {
      for (final preset in ThemePresets.all) {
        final marker = docMarkerColor(preset);
        expect(
          contrastRatio(marker, preset.surface),
          greaterThanOrEqualTo(3),
          reason: '${preset.id} surface',
        );
        expect(
          contrastRatio(marker, preset.background),
          greaterThanOrEqualTo(3),
          reason: '${preset.id} background',
        );
      }
    },
  );

  test('docTutorialById returns null for null and unknown ids', () {
    expect(docTutorialById(null), isNull);
    expect(docTutorialById('nope'), isNull);
  });

  test('DocSceneSize sizes match the spec', () {
    expect(DocSceneSize.window.size, const Size(480, 300));
    expect(DocSceneSize.phone.size, const Size(260, 460));
    expect(DocSceneSize.popup.size, const Size(360, 540));
  });

  test('docTutorialsFor filters by platform', () {
    final windowsOnly = DocTutorial(
      id: 'w',
      category: DocCategory.advanced,
      icon: Icons.shield_outlined,
      platforms: const {DocPlatform.windows},
      title: (_) => 'w',
      summary: (_) => 'w',
      steps: const [],
    );
    expect(windowsOnly.availableOn(DocPlatform.windows), isTrue);
    expect(windowsOnly.availableOn(DocPlatform.android), isFalse);
  });
}
