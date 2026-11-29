import 'package:flutter/material.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Import TikTok's JSON export into the archive, then pick its account.
final DocTutorial tiktokImportTutorial = DocTutorial(
  id: 'tiktok-import',
  category: DocCategory.tiktok,
  icon: Icons.file_download_outlined,
  platforms: const {DocPlatform.windows, DocPlatform.android},
  title: (l) => l.docsTiktokImportTitle,
  summary: (l) => l.docsTiktokImportSummary,
  steps: [
    DocStep(
      title: (l) => l.docsTiktokImport1Title,
      body: (l) => l.docsTiktokImport1Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _RequestDataScene(),
      annotations: const [
        DocRing('download', padding: 5),
        DocRing('json'),
        DocBadge('download', 1),
      ],
    ),
    DocStep(
      title: (l) => l.docsTiktokImport2Title,
      body: (l) => l.docsTiktokImport2Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _ImportScene(),
      annotations: const [
        DocRing('import'),
        DocArrow('import', from: DocArrowFrom.top),
        DocBadge('import', 2),
      ],
    ),
    DocStep(
      title: (l) => l.docsTiktokImport3Title,
      body: (l) => l.docsTiktokImport3Body,
      size: adaptiveSceneSize(),
      scene: (_) => const _PromptScene(),
      annotations: const [
        DocRing('options', padding: 6),
        DocBadge('options', 3),
      ],
    ),
  ],
);

/// TikTok's « Download your data » row with its JSON format.
class _RequestDataScene extends StatelessWidget {
  const _RequestDataScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneFrame(
      child: Center(
        child: SceneAnchor(
          name: 'download',
          child: SceneRow(
            title: l10n.docsTiktokSceneDownloadData,
            leading: const Icon(Icons.download_outlined, size: 20),
            trailing: SceneAnchor(
              name: 'json',
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: c.primary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'JSON',
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The archive's import card.
class _ImportScene extends StatelessWidget {
  const _ImportScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneFrame(
      child: Center(
        child: SceneCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.archiveDeskImportTitle,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const SceneBar(width: 150),
              const SizedBox(height: 6),
              const SceneBar(width: 110),
              const SizedBox(height: 16),
              SceneAnchor(
                name: 'import',
                child: SceneButton(
                  PlatformInfo.isMobile
                      ? l10n.archiveHubImport
                      : l10n.archiveDeskPickJson,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// « Which account does this archive come from? ».
class _PromptScene extends StatelessWidget {
  const _PromptScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget option(String label, bool selected) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(
            selected
                ? Icons.radio_button_checked_rounded
                : Icons.radio_button_unchecked_rounded,
            size: 18,
            color: selected ? c.primary : c.textSecondary,
          ),
          const SizedBox(width: 8),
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
    return SceneFrame(
      child: Center(
        child: SceneCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.archiveAccountPromptTitle,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.archiveAccountPromptBodyHandle('ana'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: c.textSecondary, fontSize: 11),
              ),
              const SizedBox(height: 8),
              SceneAnchor(
                name: 'options',
                child: Column(
                  children: [
                    option(l10n.archiveAccountDefaultName, true),
                    option('Pro', false),
                    option(l10n.archiveAccountNew, false),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: SceneButton(l10n.confirm),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
