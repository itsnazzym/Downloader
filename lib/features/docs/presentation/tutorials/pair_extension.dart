import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Pair the browser extension with the app using the 4-digit code.
final DocTutorial pairExtensionTutorial = DocTutorial(
  id: 'pair-extension',
  category: DocCategory.extension,
  icon: Icons.link_rounded,
  platforms: const {DocPlatform.windows},
  title: (l) => l.docsPairTitle,
  summary: (l) => l.docsPairSummary,
  steps: [
    DocStep(
      title: (l) => l.docsPair1Title,
      body: (l) => l.docsPair1Body,
      size: DocSceneSize.popup,
      scene: (_) => const _PopupWithCode(),
      annotations: const [DocRing('code', padding: 8), DocBadge('code', 1)],
    ),
    DocStep(
      title: (l) => l.docsPair2Title,
      body: (l) => l.docsPair2Body,
      size: DocSceneSize.window,
      scene: (_) => const _InviteScene(),
      annotations: const [DocRing('code', padding: 8), DocBadge('code', 2)],
    ),
    DocStep(
      title: (l) => l.docsPair3Title,
      body: (l) => l.docsPair3Body,
      size: DocSceneSize.window,
      scene: (_) => const _InviteScene(),
      annotations: const [
        DocRing('allow'),
        DocArrow('allow', from: DocArrowFrom.top),
        DocBadge('allow', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsPair4Title,
      body: (l) => l.docsPair4Body,
      size: DocSceneSize.window,
      scene: (_) => const _PairedBrowsersScene(),
      annotations: const [
        DocRing('browser'),
        DocRing('revoke'),
        DocBadge('browser', 4),
      ],
    ),
  ],
);

/// The extension popup waiting for approval, with its comparison code.
class _PopupWithCode extends StatelessWidget {
  const _PopupWithCode();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return ScenePopup(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: c.warning.withValues(alpha: 0.2),
            child: Icon(Icons.hourglass_top_rounded, color: c.warning),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.docsPairScenePending,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            l10n.docsPairSceneCodeLabel,
            style: TextStyle(color: c.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 8),
          const SceneAnchor(name: 'code', child: SceneCode('0042')),
        ],
      ),
    );
  }
}

/// The app's invitation dialog (same code, three answers).
class _InviteScene extends StatelessWidget {
  const _InviteScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: SceneCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.pairingInviteTitle('Chrome'),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: SceneAnchor(name: 'code', child: SceneCode('0042')),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        l10n.pairingAlwaysDeny,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: c.textSecondary, fontSize: 11),
                      ),
                    ),
                    const Spacer(),
                    SceneButton(l10n.pairingDeny, primary: false),
                    const SizedBox(width: 6),
                    SceneAnchor(
                      name: 'allow',
                      child: SceneButton(l10n.pairingAllow),
                    ),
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

/// Settings › Plugins › Browser extension: the paired browsers list.
class _PairedBrowsersScene extends StatelessWidget {
  const _PairedBrowsersScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    final date = MaterialLocalizations.of(
      context,
    ).formatShortDate(DateTime(2026, 11, 29));
    return SceneWindow(
      activeRail: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.browserExtensionsTitle,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.pairedBrowsersTitle,
            style: TextStyle(color: c.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 10),
          SceneAnchor(
            name: 'browser',
            child: SceneRow(
              title: 'Chrome',
              subtitle: l10n.pairedBrowsersPairedOn(date),
              leading: const Icon(Icons.public, size: 20),
              trailing: SceneAnchor(
                name: 'revoke',
                child: SceneButton(l10n.revokeBrowser, primary: false),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
