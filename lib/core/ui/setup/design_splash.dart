import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'package:tapload/l10n/app_localizations.dart';
import 'package:tapload/l10n/l10n_ext.dart';

import '../../design_system/foundation/typography.dart';
import '../../theme/app_colors.dart';
import '../../theme/design_spec.dart';
import 'design_splash_scenes.dart';
import 'splash_sound.dart';

/// The desktop start-up splash of the active design: a short intro, a wait
/// that follows the real warm-up, then an exit where the design's seed (its
/// logo, dock, rail…) lands on the real shell underneath while the splash
/// layer fades away.
class DesignSplash extends StatefulWidget {
  const DesignSplash({
    super.key,
    required this.progress,
    required this.status,
    required this.exiting,
    required this.onDone,
    this.action,
    this.sound = false,
  });

  /// Real warm-up progress, 0 to 1.
  final double progress;
  final String status;

  /// The app is ready; the exit plays as soon as the intro has finished.
  final bool exiting;
  final VoidCallback onDone;

  /// The "continue anyway" button, when the warm-up is stuck.
  final Widget? action;

  /// Plays the design's intro and landing sounds (off by default).
  final bool sound;

  /// Intro length, also the shortest time the splash stays on screen.
  static const introDuration = Duration(milliseconds: 1600);
  static const exitDuration = Duration(milliseconds: 600);

  @override
  State<DesignSplash> createState() => _DesignSplashState();
}

class _DesignSplashState extends State<DesignSplash>
    with TickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: DesignSplash.introDuration,
  );
  late final _exit = AnimationController(
    vsync: this,
    duration: DesignSplash.exitDuration,
  );
  // Wait-phase motion (sheens, level bars, breathing dots).
  late final _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  late final _progress = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
    value: widget.progress.clamp(0.0, 1.0),
  );
  bool _started = false;
  bool _still = false;
  SplashSound? _sound;
  String _designId = '';

  @override
  void initState() {
    super.initState();
    _intro.addStatusListener((status) {
      if (status == AnimationStatus.completed) _maybeExit();
    });
    _exit.addStatusListener((status) {
      if (status != AnimationStatus.completed) return;
      _loop.stop();
      widget.onDone();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    // Reduced motion: the finished intro frame, then a plain fade.
    _still = MediaQuery.disableAnimationsOf(context);
    _designId = DesignSpec.of(context).id;
    if (_still) {
      // Duration first: completing the intro may start the exit at once.
      _exit.duration = const Duration(milliseconds: 400);
      _intro.value = 1;
      _maybeExit();
    } else {
      _intro.forward();
      _loop.repeat();
      if (widget.sound) {
        _sound = SplashSound()..play(_designId, SplashSoundPart.intro);
      }
    }
  }

  @override
  void didUpdateWidget(DesignSplash old) {
    super.didUpdateWidget(old);
    if (widget.progress != old.progress) {
      _progress.animateTo(
        widget.progress.clamp(0.0, 1.0),
        curve: Curves.easeOutCubic,
      );
    }
    _maybeExit();
  }

  void _maybeExit() {
    if (!widget.exiting || !_intro.isCompleted) return;
    if (_exit.isAnimating || _exit.isCompleted) return;
    _exit.forward();
    _sound?.play(_designId, SplashSoundPart.landing);
  }

  @override
  void dispose() {
    _sound?.dispose();
    _intro.dispose();
    _exit.dispose();
    _loop.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final spec = DesignSpec.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Material(
      type: MaterialType.transparency,
      child: LayoutBuilder(
        builder: (context, constraints) => AnimatedBuilder(
          animation: Listenable.merge([_intro, _exit, _loop, _progress]),
          builder: (context, _) {
            final f = SplashFrame(
              size: constraints.biggest,
              colors: colors,
              l10n: context.l10n,
              rtl: rtl,
              introMs: _intro.value * DesignSplash.introDuration.inMilliseconds,
              exitMs: _still
                  ? 0
                  : _exit.value * DesignSplash.exitDuration.inMilliseconds,
              loop: _loop.value,
              progress: _progress.value,
              status: widget.status,
            );
            final scene = splashScene(spec.id, f);
            final layers = Stack(
              fit: StackFit.expand,
              children: [
                Opacity(
                  opacity: 1 - f.e(280, 600, Curves.easeOut),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(color: scene.background ?? colors.background),
                      ...scene.backdrop,
                    ],
                  ),
                ),
                Opacity(
                  opacity: 1 - f.e(0, 160),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ...scene.content,
                      if (widget.action != null)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 56,
                          child: Center(child: widget.action),
                        ),
                    ],
                  ),
                ),
                ...scene.seeds,
              ],
            );
            // The splash holds the pointer until its exit starts, so clicks
            // never reach the shell hidden underneath.
            return IgnorePointer(
              ignoring: _exit.value > 0,
              child: Listener(
                behavior: HitTestBehavior.opaque,
                child: _still
                    ? Opacity(opacity: 1 - _exit.value, child: layers)
                    : layers,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// What a design draws. [backdrop] fades with the background, [content]
/// (splash-only) fades first, [seeds] stay until they have landed.
class SplashScene {
  const SplashScene({
    this.background,
    this.backdrop = const [],
    this.content = const [],
    this.seeds = const [],
  });

  final Color? background;
  final List<Widget> backdrop;
  final List<Widget> content;
  final List<Widget> seeds;
}

/// One frame of the splash. Positions come from the 1000×720 boards of the
/// splash canvas: shell rects keep their anchor (top left, centre, bottom),
/// splash-only elements are placed around the window centre.
class SplashFrame {
  const SplashFrame({
    required this.size,
    required this.colors,
    required this.l10n,
    required this.rtl,
    required this.introMs,
    required this.exitMs,
    required this.loop,
    required this.progress,
    required this.status,
  });

  final Size size;
  final AppColors colors;
  final AppLocalizations l10n;
  final bool rtl;
  final double introMs;
  final double exitMs;

  /// 0 to 1, repeating every 1.8 s while the splash waits.
  final double loop;
  final double progress;
  final String status;

  /// Intro interval, in board milliseconds.
  double i(double from, double to, [Curve curve = Curves.linear]) =>
      _interval(introMs, from, to, curve);

  /// Exit interval, in milliseconds since the exit started.
  double e(double from, double to, [Curve curve = Curves.linear]) =>
      _interval(exitMs, from, to, curve);

  bool get exiting => exitMs > 0;

  /// A board point near the centre, in window coordinates.
  Offset c(double bx, double by) =>
      Offset(size.width / 2 + bx - 500, size.height / 2 + by - 360);

  /// A shell rect anchored at the top start corner (mirrored in RTL).
  Rect top(double l, double t, double w, double h) =>
      Rect.fromLTWH(rtl ? size.width - l - w : l, t, w, h);

  /// A shell rect centred horizontally, anchored at the top (mirrored in
  /// RTL, like the centred rows it sits in).
  Rect topCentre(double l, double t, double w, double h) =>
      Rect.fromLTWH(size.width / 2 + _mirror(l, w) - 500, t, w, h);

  /// A shell rect centred horizontally, anchored at the bottom.
  Rect bottomCentre(double l, double t, double w, double h) => Rect.fromLTWH(
    size.width / 2 + _mirror(l, w) - 500,
    size.height - 720 + t,
    w,
    h,
  );

  double _mirror(double l, double w) => rtl ? 1000 - l - w : l;

  static double _interval(double ms, double from, double to, Curve curve) {
    if (ms <= from) return curve.transform(0);
    if (ms >= to) return curve.transform(1);
    return curve.transform((ms - from) / (to - from));
  }
}

/// Box of [size] centred on [centre].
Widget placed(Offset centre, Size size, Widget child) => Positioned(
  left: centre.dx - size.width / 2,
  top: centre.dy - size.height / 2,
  width: size.width,
  height: size.height,
  child: child,
);

/// A full-width line of [height] centred on board row [by].
Widget row(SplashFrame f, double by, double height, Widget child) =>
    placed(f.c(500, by), Size(f.size.width, height), child);

/// The seed: drawn at [pose] (centre) and [scale] during the splash, it moves
/// to its [shell] rect as [p] goes from 0 to 1 (past 1 for a spring).
Widget seed(Rect shell, Offset pose, double scale, double p, Widget child) {
  final centre = Offset.lerp(pose, shell.center, p)!;
  return Positioned(
    left: centre.dx - shell.width / 2,
    top: centre.dy - shell.height / 2,
    width: shell.width,
    height: shell.height,
    child: Transform.scale(scale: lerpDouble(scale, 1, p)!, child: child),
  );
}

/// The warm-up status line in the design's UI face.
Widget statusLine(
  SplashFrame f,
  double by, {
  Color? color,
  double opacity = 1,
  bool caps = false,
  TextStyle? style,
}) {
  final text = caps ? f.status.toUpperCase() : f.status;
  return row(
    f,
    by,
    18,
    Opacity(
      opacity: opacity,
      child: Text(
        text,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style:
            style ??
            AppTypography.caption.copyWith(
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w500,
              letterSpacing: caps ? 1.2 : 0.24,
              color: color ?? f.colors.textSecondary,
            ),
      ),
    ),
  );
}

/// 0 → 1 → 0 over one period, smooth at both ends.
double bump(double phase) => 0.5 - 0.5 * math.cos(2 * math.pi * (phase % 1));

/// Curves of the designs (the repo's own beziers).
const easeDesign = Cubic(0.2, 0.8, 0.2, 1);
const easePill = Cubic(0.3, 1.25, 0.4, 1);
const easePop = Cubic(0.2, 0.9, 0.3, 1.15);
const easeDotPop = Cubic(0.2, 0.9, 0.3, 1.4);
const easeSpring = Cubic(0.3, 1.4, 0.5, 1);
const easeSweep = Cubic(0.65, 0, 0.35, 1);
