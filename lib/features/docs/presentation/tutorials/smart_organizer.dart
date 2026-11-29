import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Rules that file finished downloads into folders (Windows).
final DocTutorial smartOrganizerTutorial = DocTutorial(
  id: 'smart-organizer',
  category: DocCategory.advanced,
  icon: Icons.auto_awesome_motion_outlined,
  platforms: const {DocPlatform.windows},
  title: (l) => l.docsSmartTitle,
  summary: (l) => l.docsSmartSummary,
  steps: [
    DocStep(
      title: (l) => l.docsSmart1Title,
      body: (l) => l.docsSmart1Body,
      size: DocSceneSize.window,
      scene: (_) => const _RulesScene(),
      annotations: const [
        DocRing('add'),
        DocArrow('add', from: DocArrowFrom.bottom),
        DocBadge('add', 1),
      ],
    ),
    DocStep(
      title: (l) => l.docsSmart2Title,
      body: (l) => l.docsSmart2Body,
      size: DocSceneSize.window,
      scene: (_) => const _RuleFormScene(),
      annotations: const [DocRing('fields', padding: 6), DocBadge('fields', 2)],
    ),
    DocStep(
      title: (l) => l.docsSmart3Title,
      body: (l) => l.docsSmart3Body,
      size: DocSceneSize.window,
      scene: (_) => const _MoveScene(),
      annotations: const [
        DocRing('file', padding: 5),
        DocRing('folder', padding: 5),
        DocBadge('file', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsSmart4Title,
      body: (l) => l.docsSmart4Body,
      size: DocSceneSize.window,
      scene: (_) => const _GuessScene(),
      annotations: const [
        DocRing('guess', padding: 5),
        DocRing('existing', padding: 5),
        DocBadge('guess', 4),
      ],
    ),
  ],
);

TextStyle _bold(AppColors c, double size) => TextStyle(
  color: c.textPrimary,
  fontSize: size,
  fontWeight: FontWeight.w700,
);

/// The rules list with its add button.
class _RulesScene extends StatelessWidget {
  const _RulesScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l10n.customRules, style: _bold(c, 14))),
              SceneAnchor(
                name: 'add',
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: c.primary,
                  child: Icon(Icons.add_rounded, size: 18, color: c.onPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SceneRow(
            title: l10n.docsSmartSceneRuleName,
            subtitle: 'podcast',
            leading: const Icon(Icons.folder_outlined, size: 18),
            trailing: const SceneToggle(),
          ),
          const SizedBox(height: 6),
          const SceneRow(
            title: 'YouTube',
            subtitle: 'youtu.be',
            leading: Icon(Icons.folder_outlined, size: 18),
            trailing: SceneToggle(on: false),
          ),
        ],
      ),
    );
  }
}

/// The new-rule dialog.
class _RuleFormScene extends StatelessWidget {
  const _RuleFormScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget field(String label, double valueWidth) => Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: c.inputBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: c.textSecondary, fontSize: 10),
          ),
          const SizedBox(height: 4),
          SceneBar(width: valueWidth),
        ],
      ),
    );
    return SceneWindow(
      activeRail: 3,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: SceneCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.newRule, style: _bold(c, 13)),
                const SizedBox(height: 8),
                SceneAnchor(
                  name: 'fields',
                  child: Column(
                    children: [
                      field(l10n.nameLabel, 70),
                      field(l10n.patternKeywordOrRegex, 90),
                      field(l10n.targetSubfolder, 60),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.active,
                        style: TextStyle(color: c.textPrimary, fontSize: 12),
                      ),
                    ),
                    const SceneToggle(),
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

/// A finished download moving into the rule's folder.
class _MoveScene extends StatelessWidget {
  const _MoveScene();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 3,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SceneAnchor(
            name: 'file',
            child: SceneThumb(width: 110, height: 72),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: c.textSecondary,
              size: 26,
            ),
          ),
          SceneAnchor(
            name: 'folder',
            child: Container(
              width: 90,
              height: 72,
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: c.border),
              ),
              child: Icon(Icons.folder_rounded, size: 36, color: c.primary),
            ),
          ),
        ],
      ),
    );
  }
}

/// Smart Guess and « organize existing files ».
class _GuessScene extends StatelessWidget {
  const _GuessScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SceneAnchor(
            name: 'guess',
            child: SceneRow(
              title: l10n.smartGuessTitle,
              subtitle: l10n.smartGuessDesc,
              trailing: const SceneToggle(),
            ),
          ),
          const SizedBox(height: 8),
          SceneAnchor(
            name: 'existing',
            child: SceneRow(
              title: l10n.organizeExistingFiles,
              leading: Icon(
                Icons.folder_open,
                size: 18,
                color: c.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
