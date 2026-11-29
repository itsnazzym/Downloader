import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/scene/scene_kit.dart';
import 'package:tapload/features/docs/presentation/scene/scene_stage.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Transfer the library between PC and phone over the local network.
/// The scenes use the desktop window on both platforms (two panels).
final DocTutorial deviceTransferTutorial = DocTutorial(
  id: 'device-transfer',
  category: DocCategory.devices,
  icon: Icons.send_to_mobile_rounded,
  platforms: const {DocPlatform.windows, DocPlatform.android},
  title: (l) => l.docsTransferTitle,
  summary: (l) => l.docsTransferSummary,
  steps: [
    DocStep(
      title: (l) => l.docsTransfer1Title,
      body: (l) => l.docsTransfer1Body,
      size: DocSceneSize.window,
      scene: (_) => const _PairScene(),
      annotations: const [
        DocRing('qr', padding: 5),
        DocRing('devices', padding: 5),
        DocBadge('qr', 1),
      ],
    ),
    DocStep(
      title: (l) => l.docsTransfer2Title,
      body: (l) => l.docsTransfer2Body,
      size: DocSceneSize.window,
      scene: (_) => const _FindScene(),
      annotations: const [
        DocRing('device', padding: 5),
        DocRing('ip', padding: 5),
        DocBadge('device', 2),
      ],
    ),
    DocStep(
      title: (l) => l.docsTransfer3Title,
      body: (l) => l.docsTransfer3Body,
      size: DocSceneSize.window,
      scene: (_) => const _PayloadScene(),
      annotations: const [
        DocRing('payload', padding: 5),
        DocRing('new', padding: 5),
        DocBadge('payload', 3),
      ],
    ),
    DocStep(
      title: (l) => l.docsTransfer4Title,
      body: (l) => l.docsTransfer4Body,
      size: DocSceneSize.window,
      scene: (_) => const _SendAcceptScene(),
      annotations: const [
        DocRing('send'),
        DocRing('accept'),
        DocBadge('send', 4),
      ],
    ),
  ],
);

TextStyle _title(AppColors c) =>
    TextStyle(color: c.textPrimary, fontSize: 13, fontWeight: FontWeight.w700);

/// This PC with its QR next to the list of nearby devices.
class _PairScene extends StatelessWidget {
  const _PairScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 3,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SceneCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.transferMe, style: _title(c)),
                  const SizedBox(height: 10),
                  const SceneAnchor(name: 'qr', child: SceneQr(size: 92)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SceneAnchor(
              name: 'devices',
              child: SceneCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.transferDevices, style: _title(c)),
                    const SizedBox(height: 8),
                    const SceneRow(
                      title: 'Pixel 8',
                      leading: Icon(Icons.smartphone_rounded, size: 18),
                    ),
                    const SizedBox(height: 6),
                    const SceneRow(
                      title: 'Laptop',
                      leading: Icon(Icons.laptop_rounded, size: 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A device to tap, and the connect-by-IP card when it does not show up.
class _FindScene extends StatelessWidget {
  const _FindScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 3,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SceneCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.transferDevices, style: _title(c)),
                  const SizedBox(height: 8),
                  const SceneAnchor(
                    name: 'device',
                    child: SceneRow(
                      title: 'Pixel 8',
                      leading: Icon(Icons.smartphone_rounded, size: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SceneCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.transferDirectIpTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _title(c),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.transferDirectIpHint,
                    style: TextStyle(color: c.textSecondary, fontSize: 11),
                  ),
                  const SizedBox(height: 10),
                  SceneAnchor(
                    name: 'ip',
                    child: SceneButton(l10n.transferDirectIpAction),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// « What to send » with a creator ticked, and the only-new option.
class _PayloadScene extends StatelessWidget {
  const _PayloadScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    Widget option(String label, bool on) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(
            on
                ? Icons.check_box_rounded
                : Icons.check_box_outline_blank_rounded,
            size: 18,
            color: on ? c.primary : c.textSecondary,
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
      activeRail: 3,
      child: Center(
        child: SceneCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.transferPayload, style: _title(c)),
              const SizedBox(height: 6),
              SceneAnchor(
                name: 'payload',
                child: Column(
                  children: [
                    option('@creator', true),
                    option('@another', false),
                    option(l10n.transferEntireLibrary, false),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              SceneAnchor(
                name: 'new',
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.transferOnlyNewToggle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: c.textSecondary, fontSize: 12),
                      ),
                    ),
                    const SceneToggle(),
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

/// Send on this device, the incoming-transfer prompt on the other one.
class _SendAcceptScene extends StatelessWidget {
  const _SendAcceptScene();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    return SceneWindow(
      activeRail: 3,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SceneCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SceneBar(width: 90),
                  const SizedBox(height: 16),
                  SceneAnchor(
                    name: 'send',
                    child: SceneButton(l10n.transferSend),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Icon(Icons.arrow_forward_rounded, color: c.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: SceneCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.transferIncomingTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _title(c),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      SceneButton(l10n.transferReject, primary: false),
                      SceneAnchor(
                        name: 'accept',
                        child: SceneButton(l10n.transferAccept),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
