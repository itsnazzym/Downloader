import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// The account bar above the archive: switch, rename, delete, add, forget.
final DocTutorial tiktokAccountsTutorial = DocTutorial(
  id: 'tiktok-accounts',
  category: DocCategory.tiktok,
  icon: Icons.manage_accounts_outlined,
  platforms: const {DocPlatform.windows, DocPlatform.android},
  title: (l) => l.docsTiktokAccountsTitle,
  summary: (l) => l.docsTiktokAccountsSummary,
  steps: [
    DocStep(
      title: (l) => l.docsTiktokAccounts1Title,
      body: (l) => l.docsTiktokAccounts1Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _BarScene(),
      annotations: const [DocRing('bar', padding: 5), DocBadge('bar', 1)],
    ),
    DocStep(
      title: (l) => l.docsTiktokAccounts2Title,
      body: (l) => l.docsTiktokAccounts2Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _MenuScene(),
      annotations: const [DocRing('menu', padding: 6), DocBadge('menu', 2)],
    ),
    DocStep(
      title: (l) => l.docsTiktokAccounts3Title,
      body: (l) => l.docsTiktokAccounts3Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _MenuScene(actions: true),
      annotations: const [
        DocRing('actions', padding: 5),
        DocBadge('actions', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsTiktokAccounts4Title,
      body: (l) => l.docsTiktokAccounts4Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _MenuScene(actions: true, forget: true),
      annotations: const [DocRing('forget', padding: 5), DocBadge('forget', 4)],
    ),
  ],
);

/// One account: just its name, over the archive's videos.
class _BarScene extends StatelessWidget {
  const _BarScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SceneFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SceneAnchor(
            name: 'bar',
            child: SceneAccountPill(l10n.archiveAccountDefaultName),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < 6; i++)
                const SceneThumb(width: 64, height: 44),
            ],
          ),
        ],
      ),
    );
  }
}

/// Two accounts: the selector menu, optionally with its actions.
class _MenuScene extends StatelessWidget {
  const _MenuScene({this.actions = false, this.forget = false});

  final bool actions;
  final bool forget;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget item(String label, {bool checked = false, String? anchor}) {
      final row = Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
        child: Row(
          children: [
            SizedBox(
              width: 20,
              child: checked
                  ? Icon(Icons.check_rounded, size: 16, color: c.primary)
                  : null,
            ),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: c.textPrimary, fontSize: 12),
              ),
            ),
          ],
        ),
      );
      return anchor == null ? row : SceneAnchor(name: anchor, child: row);
    }

    final accounts = Column(
      children: [
        item(l10n.archiveAccountDefaultName, checked: true),
        item('Pro'),
      ],
    );
    final actionItems = Column(
      children: [
        item(l10n.archiveAccountRename),
        if (forget)
          item(l10n.archiveAccountForgetHandle('ana'), anchor: 'forget'),
        item(l10n.archiveAccountDelete),
        item(l10n.archiveAccountNew),
      ],
    );
    return SceneFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SceneAccountPill(l10n.archiveAccountDefaultName, chevron: true),
          const SizedBox(height: 6),
          SizedBox(
            width: 210,
            child: SceneCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SceneAnchor(name: 'menu', child: accounts),
                  if (actions) ...[
                    Divider(height: 10, color: c.border),
                    SceneAnchor(name: 'actions', child: actionItems),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
