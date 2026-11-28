import 'package:flutter/widgets.dart';
import 'package:tapload/l10n/app_localizations.dart';

/// A localized string looked up lazily, so a tutorial stays plain data.
typedef DocText = String Function(AppLocalizations l10n);

enum DocCategory { extension, tiktok, devices, advanced }

enum DocPlatform { windows, android }

/// The fixed canvas a scene is drawn on; the stage scales it uniformly.
enum DocSceneSize {
  window(Size(480, 300)),
  phone(Size(260, 460)),
  popup(Size(360, 540));

  const DocSceneSize(this.size);
  final Size size;
}

/// Where an arrow starts relative to its target; start/end follow the text
/// direction so a scene mirrors in right-to-left locales.
enum DocArrowFrom { top, bottom, start, end }

sealed class DocAnnotation {
  const DocAnnotation(this.anchor);

  /// The `SceneAnchor.name` this annotation points at.
  final String anchor;
}

class DocRing extends DocAnnotation {
  const DocRing(super.anchor, {this.padding = 6});

  final double padding;
}

class DocArrow extends DocAnnotation {
  const DocArrow(super.anchor, {this.from = DocArrowFrom.bottom});

  final DocArrowFrom from;
}

class DocBadge extends DocAnnotation {
  const DocBadge(super.anchor, this.number);

  final int number;
}

class DocStep {
  const DocStep({
    required this.title,
    required this.body,
    required this.size,
    required this.scene,
    this.annotations = const [],
  });

  final DocText title;
  final DocText body;
  final DocSceneSize size;
  final WidgetBuilder scene;
  final List<DocAnnotation> annotations;
}

class DocTutorial {
  const DocTutorial({
    required this.id,
    required this.category,
    required this.icon,
    required this.platforms,
    required this.title,
    required this.summary,
    required this.steps,
  });

  final String id;
  final DocCategory category;
  final IconData icon;
  final Set<DocPlatform> platforms;
  final DocText title;
  final DocText summary;
  final List<DocStep> steps;

  bool availableOn(DocPlatform platform) => platforms.contains(platform);
}
