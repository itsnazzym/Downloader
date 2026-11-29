import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Sync the TikTok collections through the paired browser extension.
/// Desktop only: the Android sync path was not verified for the Docs.
final DocTutorial tiktokSyncTutorial = DocTutorial(
  id: 'tiktok-sync',
  category: DocCategory.tiktok,
  icon: Icons.sync_rounded,
  platforms: const {DocPlatform.windows},
  title: (l) => l.docsTiktokSyncTitle,
  summary: (l) => l.docsTiktokSyncSummary,
  steps: [
    DocStep(
      title: (l) => l.docsTiktokSync1Title,
      body: (l) => l.docsTiktokSync1Body,
      size: DocSceneSize.window,
      scene: (_) => const _BrowserScene(),
      annotations: const [DocRing('ext', padding: 6), DocBadge('ext', 1)],
    ),
    DocStep(
      title: (l) => l.docsTiktokSync2Title,
      body: (l) => l.docsTiktokSync2Body,
      size: DocSceneSize.window,
      scene: (_) => const _AccountScene(),
      annotations: const [DocRing('bar', padding: 5), DocBadge('bar', 2)],
    ),
    DocStep(
      title: (l) => l.docsTiktokSync3Title,
      body: (l) => l.docsTiktokSync3Body,
      size: DocSceneSize.window,
      scene: (_) => const _SyncCardScene(),
      annotations: const [
        DocRing('sync'),
        DocArrow('sync', from: DocArrowFrom.top),
        DocBadge('sync', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsTiktokSync4Title,
      body: (l) => l.docsTiktokSync4Body,
      size: DocSceneSize.window,
      scene: (_) => const _MismatchScene(),
      annotations: const [
        DocRing('app', padding: 6),
        DocRing('browser', padding: 6),
        DocBadge('browser', 4),
      ],
    ),
  ],
);

/// The browser on tiktok.com with the paired extension icon.
class _BrowserScene extends StatelessWidget {
  const _BrowserScene();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return SceneWindow(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 26,
                  alignment: AlignmentDirectional.centerStart,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: c.borderSubtle),
                  ),
                  child: Text(
                    'tiktok.com',
                    style: TextStyle(color: c.textSecondary, fontSize: 11),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SceneAnchor(
                name: 'ext',
                child: SizedBox(
                  width: 26,
                  height: 26,
                  child: Stack(
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 10,
                          backgroundColor: c.primary,
                        ),
                      ),
                      PositionedDirectional(
                        end: 1,
                        bottom: 1,
                        child: CircleAvatar(
                          radius: 4,
                          backgroundColor: c.success,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < 8; i++)
                const SceneThumb(width: 80, height: 54),
            ],
          ),
        ],
      ),
    );
  }
}

/// The account bar with the account to update.
class _AccountScene extends StatelessWidget {
  const _AccountScene();

  @override
  Widget build(BuildContext context) {
    return SceneWindow(
      activeRail: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SceneAnchor(
            name: 'bar',
            child: const SceneAccountPill('Pro', chevron: true),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < 6; i++)
                const SceneThumb(width: 80, height: 54),
            ],
          ),
        ],
      ),
    );
  }
}

/// The collections sync card.
class _SyncCardScene extends StatelessWidget {
  const _SyncCardScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 1,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: SceneCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.archiveDeskSyncTitle,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.archiveDeskSyncConnected,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: c.textSecondary, fontSize: 11),
                ),
                const SizedBox(height: 14),
                SceneAnchor(
                  name: 'sync',
                  child: SceneButton(l10n.archiveDeskSyncAction),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The app's selected account against the browser's signed-in one.
class _MismatchScene extends StatelessWidget {
  const _MismatchScene();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 1,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SceneAnchor(name: 'app', child: SceneAccountPill('Pro')),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Icon(
                Icons.compare_arrows_rounded,
                color: c.error,
                size: 22,
              ),
            ),
            const SceneAnchor(name: 'browser', child: SceneAccountPill('@ana')),
          ],
        ),
      ),
    );
  }
}
