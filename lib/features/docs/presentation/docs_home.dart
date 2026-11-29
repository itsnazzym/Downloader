import 'package:flutter/material.dart';
import 'package:tapload/core/design_system/design_skin.dart';
import 'package:tapload/core/design_system/foundation/spacing.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/core/ui/settings/widgets/settings_tiles.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/l10n/app_localizations.dart';
import 'package:tapload/l10n/l10n_ext.dart';

String docCategoryLabel(AppLocalizations l10n, DocCategory c) => switch (c) {
  DocCategory.extension => l10n.docsCategoryExtension,
  DocCategory.tiktok => l10n.docsCategoryTiktok,
  DocCategory.devices => l10n.docsCategoryDevices,
  DocCategory.advanced => l10n.docsCategoryAdvanced,
};

/// Tutorials grouped by category, one card each.
class DocsHome extends StatelessWidget {
  const DocsHome({super.key, required this.tutorials, required this.onOpen});

  final List<DocTutorial> tutorials;
  final ValueChanged<DocTutorial> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.m,
        AppSpacing.s,
        AppSpacing.m,
        AppSpacing.xl,
      ),
      children: [
        for (final category in DocCategory.values) ...[
          if (tutorials.any((t) => t.category == category)) ...[
            SectionTitle(docCategoryLabel(l10n, category)),
            for (final t in tutorials.where((t) => t.category == category))
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: _TutorialCard(tutorial: t, onTap: () => onOpen(t)),
              ),
            const SizedBox(height: AppSpacing.s),
          ],
        ],
      ],
    );
  }
}

class _TutorialCard extends StatelessWidget {
  const _TutorialCard({required this.tutorial, required this.onTap});

  final DocTutorial tutorial;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    final decoration = designPanel(
      context,
      BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.border),
      ),
    );
    final radius = decoration.borderRadius is BorderRadius
        ? decoration.borderRadius as BorderRadius
        : BorderRadius.circular(12);
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Ink(
          decoration: decoration,
          padding: const EdgeInsets.all(AppSpacing.s),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(tutorial.icon, color: c.primary, size: 22),
              ),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutorial.title(l10n),
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tutorial.summary(l10n),
                      style: TextStyle(color: c.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                l10n.docsStepCount(tutorial.steps.length),
                style: TextStyle(color: c.textSecondary, fontSize: 12),
              ),
              Icon(Icons.chevron_right_rounded, color: c.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
