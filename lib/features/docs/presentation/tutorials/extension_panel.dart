import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// The extension's video panel: open it, select, send, follow, like.
final DocTutorial extensionPanelTutorial = DocTutorial(
  id: 'extension-panel',
  category: DocCategory.extension,
  icon: Icons.view_sidebar_outlined,
  platforms: const {DocPlatform.windows},
  title: (l) => l.docsPanelTitle,
  summary: (l) => l.docsPanelSummary,
  steps: [
    DocStep(
      title: (l) => l.docsPanel1Title,
      body: (l) => l.docsPanel1Body,
      size: DocSceneSize.popup,
      scene: (_) => const _PopupOpenScene(),
      annotations: const [
        DocRing('open'),
        DocArrow('open', from: DocArrowFrom.bottom),
        DocBadge('open', 1),
      ],
    ),
    DocStep(
      title: (l) => l.docsPanel2Title,
      body: (l) => l.docsPanel2Body,
      size: DocSceneSize.window,
      scene: (_) => const _SelectScene(),
      annotations: const [
        DocRing('selected', padding: 6),
        DocBadge('selected', 2),
      ],
    ),
    DocStep(
      title: (l) => l.docsPanel3Title,
      body: (l) => l.docsPanel3Body,
      size: DocSceneSize.window,
      scene: (_) => const _QueueScene(),
      annotations: const [
        DocRing('send'),
        DocRing('queue'),
        DocBadge('send', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsPanel4Title,
      body: (l) => l.docsPanel4Body,
      size: DocSceneSize.window,
      scene: (_) => const _LikeScene(),
      annotations: const [
        DocRing('like', padding: 5),
        DocRing('bookmark', padding: 5),
        DocBadge('like', 4),
      ],
    ),
  ],
);

class _PopupOpenScene extends StatelessWidget {
  const _PopupOpenScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ScenePopup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SceneBar(width: 140, height: 9),
          const SizedBox(height: 10),
          const SceneBar(width: 220),
          const SizedBox(height: 40),
          Center(
            child: SceneAnchor(
              name: 'open',
              child: SceneButton(l10n.docsPanelSceneOpen),
            ),
          ),
          const SizedBox(height: 60),
          const SceneBar(width: 180),
          const SizedBox(height: 10),
          const SceneBar(width: 120),
        ],
      ),
    );
  }
}

/// The panel grid: the first row is selected (click, Shift+click or drag).
class _SelectScene extends StatelessWidget {
  const _SelectScene();

  @override
  Widget build(BuildContext context) {
    Widget row(bool selected) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 3; i++)
          SceneThumb(selected: selected, width: 112, height: 70),
      ],
    );
    return SceneWindow(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SceneAnchor(name: 'selected', child: row(true)),
          const SizedBox(height: 14),
          row(false),
        ],
      ),
    );
  }
}

/// « Send selection » then the live queue.
class _QueueScene extends StatelessWidget {
  const _QueueScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget item(double progress) => Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Row(
        children: [
          const SceneThumb(width: 54, height: 36),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SceneBar(width: 110),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    color: c.primary,
                    backgroundColor: c.surfaceHighlight,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(Icons.close_rounded, size: 16, color: c.textSecondary),
        ],
      ),
    );
    return SceneWindow(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: SceneAnchor(
              name: 'send',
              child: SceneButton(l10n.docsPanelSceneSend),
            ),
          ),
          const SizedBox(height: 12),
          SceneAnchor(
            name: 'queue',
            child: Column(children: [item(0.7), item(0.35)]),
          ),
        ],
      ),
    );
  }
}

/// An X card with Like and Bookmark.
class _LikeScene extends StatelessWidget {
  const _LikeScene();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    Widget action(String id, IconData icon) => SceneAnchor(
      name: id,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: c.surfaceHighlight,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: c.textPrimary),
      ),
    );
    return SceneWindow(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 260),
          child: SceneCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: SceneThumb(width: 220, height: 80)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const SceneBar(width: 90),
                    const Spacer(),
                    action('like', Icons.favorite_border_rounded),
                    const SizedBox(width: 10),
                    action('bookmark', Icons.bookmark_border_rounded),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
