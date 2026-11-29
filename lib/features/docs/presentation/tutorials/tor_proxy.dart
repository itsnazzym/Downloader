import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Route downloads through the bundled Tor (Settings › Advanced, Windows).
final DocTutorial torProxyTutorial = DocTutorial(
  id: 'tor-proxy',
  category: DocCategory.advanced,
  icon: Icons.shield_outlined,
  platforms: const {DocPlatform.windows},
  title: (l) => l.docsTorTitle,
  summary: (l) => l.docsTorSummary,
  steps: [
    DocStep(
      title: (l) => l.docsTor1Title,
      body: (l) => l.docsTor1Body,
      size: DocSceneSize.window,
      scene: (_) => const _ProxyScene(_TorState.stopped),
      annotations: const [DocRing('switch', padding: 5), DocBadge('switch', 1)],
    ),
    DocStep(
      title: (l) => l.docsTor2Title,
      body: (l) => l.docsTor2Body,
      size: DocSceneSize.window,
      scene: (_) => const _ProxyScene(_TorState.ready),
      annotations: const [DocRing('status', padding: 5), DocBadge('status', 2)],
    ),
    DocStep(
      title: (l) => l.docsTor3Title,
      body: (l) => l.docsTor3Body,
      size: DocSceneSize.window,
      scene: (_) => const _ProxyScene(_TorState.failed),
      annotations: const [DocRing('status', padding: 5), DocBadge('status', 3)],
    ),
  ],
);

enum _TorState { stopped, ready, failed }

/// The Advanced « Use a proxy » switch with its Tor status line.
class _ProxyScene extends StatelessWidget {
  const _ProxyScene(this.state);

  final _TorState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    final (status, color) = switch (state) {
      _TorState.stopped => (l10n.torProxyStopped, c.textSecondary),
      _TorState.ready => (l10n.torProxyReady, c.success),
      _TorState.failed => (l10n.torProxyFailed, c.error),
    };
    return SceneWindow(
      activeRail: 3,
      child: Center(
        child: SceneCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.security, size: 20, color: c.textSecondary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.useProxy,
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SceneAnchor(
                    name: 'switch',
                    child: SceneToggle(on: state != _TorState.stopped),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SceneAnchor(
                name: 'status',
                child: Row(
                  children: [
                    Icon(
                      switch (state) {
                        _TorState.stopped => Icons.circle_outlined,
                        _TorState.ready => Icons.check_circle_rounded,
                        _TorState.failed => Icons.error_outline_rounded,
                      },
                      size: 16,
                      color: color,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        status,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: color, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
