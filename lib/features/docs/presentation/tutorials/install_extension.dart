import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Install the browser extension from Settings › Plugins.
final DocTutorial installExtensionTutorial = DocTutorial(
  id: 'install-extension',
  category: DocCategory.extension,
  icon: Icons.extension_rounded,
  platforms: const {DocPlatform.windows},
  title: (l) => l.docsInstallTitle,
  summary: (l) => l.docsInstallSummary,
  steps: [
    DocStep(
      title: (l) => l.docsInstall1Title,
      body: (l) => l.docsInstall1Body,
      size: DocSceneSize.window,
      scene: (_) => const _PickBrowserScene(),
      annotations: const [
        DocRing('chrome'),
        DocRing('firefox'),
        DocBadge('chrome', 1),
      ],
    ),
    DocStep(
      title: (l) => l.docsInstall2Title,
      body: (l) => l.docsInstall2Body,
      size: DocSceneSize.window,
      scene: (_) => const _GuideDialogScene(),
      annotations: const [DocRing('steps', padding: 8), DocBadge('steps', 2)],
    ),
    DocStep(
      title: (l) => l.docsInstall3Title,
      body: (l) => l.docsInstall3Body,
      size: DocSceneSize.window,
      scene: (_) => const _LoadUnpackedScene(),
      annotations: const [
        DocRing('devmode', padding: 8),
        DocRing('load'),
        DocBadge('devmode', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsInstall4Title,
      body: (l) => l.docsInstall4Body,
      size: DocSceneSize.window,
      scene: (_) => const _PinScene(),
      annotations: const [
        DocRing('pin', padding: 8),
        DocArrow('pin', from: DocArrowFrom.bottom),
        DocBadge('pin', 4),
      ],
    ),
  ],
);

/// Settings › Plugins › Browser extension: one install card per browser.
class _PickBrowserScene extends StatelessWidget {
  const _PickBrowserScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget card(String title, String id, String label) => Expanded(
      child: SceneCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: c.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 8),
            const SceneBar(width: 90),
            const SizedBox(height: 14),
            SceneAnchor(name: id, child: SceneButton(label)),
          ],
        ),
      ),
    );
    return SceneWindow(
      activeRail: 2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.browserExtensionsTitle,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              card(l10n.chromeExtensionTitle, 'chrome', l10n.installInChrome),
              const SizedBox(width: 10),
              card(
                l10n.firefoxExtensionTitle,
                'firefox',
                l10n.installInFirefox,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The install guide dialog: two steps done, the third running.
class _GuideDialogScene extends StatelessWidget {
  const _GuideDialogScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget row(String label, bool done) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_rounded : Icons.more_horiz_rounded,
            size: 18,
            color: done ? c.success : c.textSecondary,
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
                  l10n.extensionInstallGuideTitle,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                SceneAnchor(
                  name: 'steps',
                  child: Column(
                    children: [
                      row(l10n.extensionStepDownload, true),
                      row(l10n.extensionStepCopyPath, true),
                      row(l10n.extensionStepOpenBrowser, false),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The browser's extensions page: Developer mode, then Load unpacked.
class _LoadUnpackedScene extends StatelessWidget {
  const _LoadUnpackedScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      child: Center(
        child: SceneCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.docsInstallSceneExtensions,
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SceneAnchor(
                    name: 'devmode',
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.docsInstallSceneDevMode,
                          style: TextStyle(
                            color: c.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const SceneToggle(),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: SceneAnchor(
                  name: 'load',
                  child: SceneButton(l10n.docsInstallSceneLoad, primary: false),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The browser's extensions menu with TapLoad and its pin.
class _PinScene extends StatelessWidget {
  const _PinScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      child: Align(
        alignment: AlignmentDirectional.topEnd,
        child: SizedBox(
          width: 230,
          child: SceneCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.docsInstallSceneExtensions,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                SceneRow(
                  title: 'TapLoad',
                  leading: CircleAvatar(radius: 9, backgroundColor: c.primary),
                  trailing: const SceneAnchor(
                    name: 'pin',
                    child: Icon(Icons.push_pin_outlined, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
