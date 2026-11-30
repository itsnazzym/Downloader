import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';

import 'package:tapload/l10n/l10n_ext.dart';

import '../../bootstrap/app_warmup_provider.dart';
import '../../platform/platform_info.dart';
import '../../providers/settings_provider.dart';
import '../../setup/dependency_bootstrap_provider.dart';
import '../../theme/app_colors.dart';
import 'design_splash.dart';
import 'oled_launch_screen.dart';

/// The start-up screen: the active design's splash on desktop, the OLED
/// launch screen on phones. Shown until the real warm-up (binaries, local
/// services, library) is done.
class AppLaunchOverlay extends ConsumerStatefulWidget {
  const AppLaunchOverlay({super.key, required this.libraryReady});

  final bool libraryReady;

  @override
  ConsumerState<AppLaunchOverlay> createState() => _AppLaunchOverlayState();
}

class _AppLaunchOverlayState extends ConsumerState<AppLaunchOverlay> {
  bool _dismissed = false;

  /// Phones keep the intro on screen long enough to be seen, even when the
  /// warm-up finishes instantly. On desktop the design splash has its own
  /// intro, which plays in full before the exit.
  bool _introPlayed = !PlatformInfo.isMobile;
  Timer? _introTimer;

  @override
  void initState() {
    super.initState();
    if (!_introPlayed) {
      _introTimer = Timer(const Duration(milliseconds: 1700), () {
        if (mounted) setState(() => _introPlayed = true);
      });
    }
  }

  @override
  void dispose() {
    _introTimer?.cancel();
    super.dispose();
  }

  void _dismiss() {
    if (mounted) setState(() => _dismissed = true);
  }

  @override
  Widget build(BuildContext context) {
    final warmup = ref.watch(appWarmupProvider);
    final depState = ref.watch(dependencyBootstrapProvider);

    // Once the splash has gone, remove it from the layout.
    if (_dismissed) {
      return const SizedBox.shrink();
    }

    final isCompleted =
        warmup.isCompleted && widget.libraryReady && _introPlayed;
    final libraryPending = !widget.libraryReady && warmup.isCompleted;
    void continueAnyway() =>
        ref.read(appWarmupProvider.notifier).continueAnyway();

    if (PlatformInfo.isMobile) {
      return IgnorePointer(
        ignoring: isCompleted,
        child: AnimatedOpacity(
          opacity: isCompleted ? 0.0 : 1.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOutCubic,
          onEnd: () {
            if (isCompleted) _dismiss();
          },
          child: Material(
            color: const Color(0xFF000000),
            child: SizedBox.expand(
              child: OledLaunchScreen(
                progress: libraryPending ? 0.92 : warmup.progress,
                finishing: isCompleted || warmup.isCompleted,
                showContinue: warmup.canContinueAnyway,
                onContinue: continueAnyway,
              ),
            ),
          ),
        ),
      );
    }

    // A binary download (first launch) drives the bar and the status line.
    final l10n = context.l10n;
    final downloading = depState.fraction != null;
    final progress = downloading
        ? depState.fraction!.clamp(0.0, 1.0)
        : (libraryPending ? 0.92 : warmup.progress.clamp(0.0, 1.0));
    final status = downloading && depState.toolName.isNotEmpty
        ? l10n.launchDownloadingTool(
            depState.toolName,
            (progress * 100).round(),
          )
        : (libraryPending ? l10n.launchLoadingLibrary : warmup.statusMessage);
    final colors = AppColors.of(context);

    return DragToMoveArea(
      child: DesignSplash(
        progress: progress,
        status: status,
        exiting: isCompleted,
        onDone: _dismiss,
        sound: ref.watch(settingsProvider.select((s) => s.splashSound)),
        action: warmup.canContinueAnyway
            ? OutlinedButton(
                onPressed: continueAnyway,
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.textPrimary,
                  side: BorderSide(color: colors.border),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                child: Text(l10n.launchContinueAnyway),
              )
            : null,
      ),
    );
  }
}
