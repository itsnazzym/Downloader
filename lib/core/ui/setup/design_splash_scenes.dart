import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../features/designs/oled/oled_theme.dart';
import '../../../features/designs/pastille/pastille_kit.dart';
import '../../bootstrap/app_warmup_models.dart';
import '../../design_system/foundation/typography.dart';
import '../../theme/design_spec.dart';
import 'design_splash.dart';

/// The scene of design [id] (see the splash canvas, one board per design).
/// Shell rects were measured on the real shells (test/visual).
SplashScene splashScene(String id, SplashFrame f) => switch (id) {
  'porcelaine' => _porcelaine(f),
  'pastille' => _pastille(f),
  'studio' => _studio(f),
  'terminal' => _terminal(f),
  'nocturne' => _nocturne(f),
  'oled' => _oled(f),
  'ios' => _ios(f),
  _ => _signal(f),
};

/// A bar of [size] filled to the real progress, with a sweeping sheen.
Widget _sheenBar(
  SplashFrame f,
  Offset centre,
  Size size, {
  required Color track,
  required Color fill,
  required double reveal,
}) => placed(
  centre,
  size,
  Transform.scale(
    scaleX: reveal,
    alignment: Alignment.centerLeft,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: track)),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: size.width * f.progress,
            child: ColoredBox(color: fill),
          ),
          Positioned(
            left:
                -size.width * 0.35 +
                size.width * 1.35 * easeSweep.transform(f.loop),
            top: 0,
            bottom: 0,
            width: size.width * 0.35,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0x00FFFFFF),
                    Color(0x8CFFFFFF),
                    Color(0x00FFFFFF),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
);

/// A full-height line sweeping across the window as [u] goes 0 → 1.
Widget _beam(SplashFrame f, double u, Color color, {double width = 2}) {
  if (u <= 0 || u >= 1) return const SizedBox.shrink();
  final opacity = u < 0.1 ? u / 0.1 : (u > 0.9 ? (1 - u) / 0.1 : 1.0);
  return Positioned(
    left: -40 + (f.size.width + 80) * easeSweep.transform(u),
    top: 32,
    bottom: 0,
    width: width,
    child: Opacity(
      opacity: opacity,
      child: ColoredBox(color: color),
    ),
  );
}

/// Signal: the chartreuse mark pops at the centre, "tapload" rises letter by
/// letter over a sheen bar and level bars; the mark lands in the top bar.
SplashScene _signal(SplashFrame f) {
  final c = f.colors;
  final accent = c.primary;
  final word = AppTypography.display(
    52,
    weight: FontWeight.w600,
  ).copyWith(color: c.textPrimary, height: 64 / 52, letterSpacing: -1.56);
  const letters = 'tapload';

  // Arrow: drops in, then falls through the mark once more.
  var arrowY = -26 * (1 - f.i(140, 460, easeDesign));
  final again = f.i(900, 1520);
  if (again > 0 && again < 1) {
    const fall = Cubic(0.6, 0, 0.3, 1);
    arrowY = again < 0.45
        ? 26 * fall.transform(again / 0.45)
        : -26 * (1 - fall.transform((again - 0.45) / 0.55));
  }

  return SplashScene(
    content: [
      row(
        f,
        388,
        64,
        ClipRect(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            textDirection: TextDirection.ltr,
            children: [
              for (var k = 0; k < letters.length; k++)
                Transform.translate(
                  offset: Offset(
                    0,
                    70 * (1 - f.i(300 + 45.0 * k, 820 + 45.0 * k, easeDesign)),
                  ),
                  child: Text(letters[k], style: word),
                ),
            ],
          ),
        ),
      ),
      _sheenBar(
        f,
        f.c(500, 449),
        const Size(168, 6),
        track: const Color(0xFF22221E),
        fill: accent,
        reveal: f.i(200, 500, easeDesign),
      ),
      statusLine(f, 479, opacity: f.i(600, 900)),
      placed(
        f.c(500, 524),
        const Size(106, 28),
        Opacity(
          opacity: f.i(700, 1000),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            textDirection: TextDirection.ltr,
            children: [
              for (var k = 0; k < 7; k++) ...[
                if (k > 0) const SizedBox(width: 6),
                Transform.scale(
                  scaleY: 0.25 + 0.75 * bump(f.loop * 2 - k * 0.122),
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: 10,
                    height: 28,
                    decoration: BoxDecoration(
                      color: k == 6
                          ? accent
                          : c.textPrimary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ],
    seeds: [
      seed(
        f.top(32, 54, 30, 30),
        f.c(500, 284),
        3.2,
        f.e(0, 380, easePill),
        Transform.scale(
          scale: f.i(0, 380, easePill),
          child: Container(
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.18),
                  blurRadius: 14,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Transform.translate(
                offset: Offset(0, arrowY),
                child: Icon(Icons.south_rounded, size: 18, color: c.onPrimary),
              ),
            ),
          ),
        ),
      ),
      _beam(f, f.i(60, 760), accent),
      _beam(f, f.e(0, 500), accent),
    ],
  );
}

/// Porcelaine: a dot board opens from the centre, the dock's brand capsule
/// drops in with a glint, six tone tiles sway; the capsule docks on top.
SplashScene _porcelaine(SplashFrame f) {
  final c = f.colors;
  const tiles = [
    Color(0xFFC9D3CC),
    Color(0xFFD8CFBD),
    Color(0xFFCDCAD8),
    Color(0xFFD5CEC4),
    Color(0xFFD6CBD2),
    Color(0xFFCDD2C2),
  ];
  final drop = f.i(0, 420, easeDesign);
  final glint = f.i(700, 1500, easeDesign);
  final dock = f.e(0, 420, easeDesign);
  return SplashScene(
    backdrop: [
      CustomPaint(
        painter: _DotBoardPainter(
          color: c.textPrimary.withValues(alpha: 0.13),
          centre: f.c(500, 340),
          radius: 680 * f.i(100, 1200, easeDesign),
        ),
      ),
    ],
    content: [
      _sheenBar(
        f,
        f.c(500, 412),
        const Size(176, 8),
        track: c.textPrimary.withValues(alpha: 0.08),
        fill: c.primary,
        reveal: f.i(220, 520, easeDesign),
      ),
      statusLine(f, 441, opacity: f.i(600, 900)),
      placed(
        f.c(500, 494),
        const Size(290, 40),
        Row(
          textDirection: TextDirection.ltr,
          children: [
            for (var k = 0; k < tiles.length; k++) ...[
              if (k > 0) const SizedBox(width: 10),
              Opacity(
                opacity: f.i(520 + 50.0 * k, 860 + 50.0 * k),
                child: Transform.translate(
                  offset: Offset(
                    0,
                    16 * (1 - f.i(520 + 50.0 * k, 860 + 50.0 * k, easeDesign)),
                  ),
                  child: Transform.rotate(
                    angle:
                        -2.5 *
                        math.pi /
                        180 *
                        math.cos(2 * math.pi * (f.loop - k / 12)),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: tiles[k],
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: c.textPrimary.withValues(alpha: 0.06),
                            spreadRadius: 1,
                          ),
                          BoxShadow(
                            color: c.textPrimary.withValues(alpha: 0.18),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                            spreadRadius: -8,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ],
    seeds: [
      seed(
        f.topCentre(49.5, 59.5, 116, 47),
        f.c(500, 330),
        1.6,
        dock,
        // The dock's width follows its labels: hand over by fading.
        Opacity(
          opacity: drop * (1 - f.e(300, 560)),
          child: Transform.translate(
            offset: Offset(0, -10 * (1 - drop)),
            child: Container(
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(
                    color: c.textPrimary.withValues(
                      alpha: 0.1 * (1 - dock.clamp(0.0, 1.0)),
                    ),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                    spreadRadius: -6,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: Stack(
                  children: [
                    Positioned(
                      left: 13,
                      top: 0,
                      bottom: 0,
                      child: Row(
                        textDirection: TextDirection.ltr,
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: c.textPrimary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.download_rounded,
                              size: 15,
                              color: c.background,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'TapLoad',
                            style: AppTypography.bodySmall.copyWith(
                              fontSize: 14,
                              height: 1,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (glint > 0 && glint < 1)
                      Positioned(
                        left: -40 + 180 * glint,
                        top: -20,
                        width: 30,
                        height: 90,
                        child: Opacity(
                          opacity: glint < 0.2 ? glint / 0.2 : 1 - glint,
                          child: Transform.rotate(
                            angle: 18 * math.pi / 180,
                            child: const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0x00FFFFFF),
                                    Color(0xE6FFFFFF),
                                    Color(0x00FFFFFF),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class _DotBoardPainter extends CustomPainter {
  const _DotBoardPainter({
    required this.color,
    required this.centre,
    required this.radius,
  });

  final Color color;
  final Offset centre;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    if (radius <= 0) return;
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: centre, radius: radius)),
    );
    final paint = Paint()..color = color;
    for (var y = 32 + 11.0; y < size.height; y += 22) {
      for (var x = 11.0; x < size.width; x += 22) {
        canvas.drawCircle(Offset(x, y), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotBoardPainter old) =>
      old.radius != radius || old.color != color || old.centre != centre;
}

/// Pastille: the wordmark, a 100-dot matrix filled with the real progress
/// in four tile colours, and the dock's six dots, which hop then drop into
/// the dock at the bottom.
SplashScene _pastille(SplashFrame f) {
  final c = f.colors;
  final t = DesignSpec.pastille.tiles;
  // Dock order: butter, sky, rose, sage, lavender, settings.
  final dots = [t[4], t[3], t[2], t[1], t[0], pMuted];
  const dockX = [346.5, 445.0, 495.0, 545.0, 595.0, 645.0];
  final rows = [t[4], t[3], t[2], t[1]];
  final lit = (f.progress * 100).round();
  final poseY = f.c(500, 300).dy;
  return SplashScene(
    content: [
      row(
        f,
        236,
        56,
        Opacity(
          opacity: f.i(150, 450),
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - f.i(150, 550, easeDesign))),
            child: Text(
              'tapload',
              textAlign: TextAlign.center,
              style: AppTypography.display(
                48,
                weight: FontWeight.w700,
              ).copyWith(color: c.textPrimary, height: 56 / 48),
            ),
          ),
        ),
      ),
      placed(
        f.c(500, 392),
        const Size(25 * 14 - 6, 4 * 14 - 6),
        Opacity(
          opacity: f.i(400, 700),
          child: Column(
            children: [
              for (var r = 0; r < 4; r++) ...[
                if (r > 0) const SizedBox(height: 6),
                Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    for (var k = 0; k < 25; k++) ...[
                      if (k > 0) const SizedBox(width: 6),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: r * 25 + k < lit
                              ? rows[r]
                              : c.textPrimary.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      statusLine(f, 454, opacity: f.i(600, 900)),
    ],
    seeds: [
      for (var k = 0; k < 6; k++)
        seed(
          f.bottomCentre(dockX[k] - 5, 669, 10, 10),
          Offset(f.size.width / 2 + (f.rtl ? 2.5 - k : k - 2.5) * 50, poseY),
          2.4,
          f.e(30.0 * k, 380 + 30.0 * k, easeDesign),
          Transform.translate(
            offset: Offset(0, -7 * bump(f.i(560 + 70.0 * k, 860 + 70.0 * k))),
            child: Transform.scale(
              scale: f.i(30.0 * k, 330 + 30.0 * k, easeDotPop),
              // The dock's spacing follows its labels: hand over by fading.
              child: Opacity(
                opacity: 1 - f.e(320 + 30.0 * k, 560 + 30.0 * k),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dots[k],
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}

/// Studio: an ink band wipes the page, the sidebar wordmark sits large on
/// an editorial grid (rule, caps status, hairlines, crop marks, a rec dot);
/// a red band wipes it away and the wordmark returns to the sidebar.
SplashScene _studio(SplashFrame f) {
  final c = f.colors;
  const red = Color(0xFFD6402B);
  final ink = c.textPrimary;
  Widget wipe(double u, Color color) {
    if (u <= 0 || u >= 1) return const SizedBox.shrink();
    final w = f.size.width;
    return Positioned(
      left: -w + 2 * w * easeSweep.transform(u),
      top: 32,
      bottom: 0,
      width: w,
      child: ColoredBox(color: color),
    );
  }

  Widget corner(double bx, double by, Alignment a) => placed(
    f.c(bx, by),
    const Size(16, 16),
    Opacity(
      opacity: f.i(200, 500),
      child: CustomPaint(painter: _CropMarkPainter(ink, a)),
    ),
  );

  return SplashScene(
    content: [
      placed(
        f.c(500, 377),
        const Size(760, 2),
        Transform.scale(
          scaleX: f.i(200, 700, easeDesign),
          alignment: Alignment.centerLeft,
          child: Stack(
            children: [
              Positioned.fill(
                child: ColoredBox(color: ink.withValues(alpha: 0.12)),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 760 * f.progress,
                child: ColoredBox(color: ink),
              ),
            ],
          ),
        ),
      ),
      placed(
        f.c(500, 401),
        const Size(760, 18),
        Opacity(
          opacity: f.i(500, 800),
          child: Text(
            f.status.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.caption.copyWith(
              fontSize: 11,
              height: 18 / 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
              color: c.textSecondary,
            ),
          ),
        ),
      ),
      for (var k = 0; k < 4; k++)
        placed(
          f.c(500, 436 + 40.0 * k),
          const Size(760, 1),
          Transform.scale(
            scaleX: f.i(300 + 80.0 * k, 800 + 80.0 * k, easeDesign),
            alignment: Alignment.centerLeft,
            child: ColoredBox(color: ink.withValues(alpha: 0.1)),
          ),
        ),
      placed(
        f.c(873, 331),
        const Size(10, 10),
        Opacity(
          opacity: f.i(400, 600) * (0.35 + 0.65 * bump(f.loop)),
          child: const DecoratedBox(
            decoration: BoxDecoration(shape: BoxShape.circle, color: red),
          ),
        ),
      ),
      corner(112, 268, Alignment.topLeft),
      corner(888, 268, Alignment.topRight),
      corner(112, 594, Alignment.bottomLeft),
      corner(888, 594, Alignment.bottomRight),
    ],
    seeds: [_wordmarkSeed(f), wipe(f.i(0, 520), ink), wipe(f.e(0, 460), red)],
  );
}

Widget _wordmarkSeed(SplashFrame f) {
  final ink = f.colors.textPrimary;
  return seed(
    f.top(24, 53, 82, 18),
    f.c(284, 318),
    4,
    f.e(0, 420, easeDesign),
    Opacity(
      opacity: f.i(300, 600),
      child: _line([
        Icon(Icons.download_rounded, size: 16, color: ink),
        const SizedBox(width: 8),
        Text(
          'TapLoad',
          style: AppTypography.display(
            15,
            weight: FontWeight.w600,
          ).copyWith(color: ink, letterSpacing: -0.3),
        ),
      ]),
    ),
  );
}

/// A row that may outgrow its seed rect (fallback font) without an error.
Widget _line(List<Widget> children) => OverflowBox(
  alignment: Alignment.centerLeft,
  maxWidth: double.infinity,
  child: Row(
    mainAxisSize: MainAxisSize.min,
    textDirection: TextDirection.ltr,
    children: children,
  ),
);

class _CropMarkPainter extends CustomPainter {
  const _CropMarkPainter(this.color, this.corner);

  final Color color;
  final Alignment corner;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1;
    final x = corner.x < 0 ? 0.0 : size.width;
    final y = corner.y < 0 ? 0.0 : size.height;
    canvas.drawLine(Offset(x, y), Offset(size.width - x, y), p);
    canvas.drawLine(Offset(x, y), Offset(x, size.height - y), p);
  }

  @override
  bool shouldRepaint(_CropMarkPainter old) => old.color != color;
}

/// Terminal: the screen flickers on, `tapload` types itself in place, a boot
/// log prints by hard cuts with a segment bar on the real progress; glitch
/// slices and a flash cut to the shell.
SplashScene _terminal(SplashFrame f) {
  final c = f.colors;
  TextStyle mono(Color color, {FontWeight weight = FontWeight.w400}) =>
      AppTypography.mono.copyWith(
        fontSize: 12.5,
        height: 18 / 12.5,
        color: color,
        fontWeight: weight,
      );
  const name = 'tapload';
  final typed = (f.i(80, 80 + 60.0 * name.length) * name.length).floor();
  final cursorOn = f.exiting || ((f.introMs + f.loop * 1800) ~/ 400).isEven;
  final cells = (f.progress * 30).round();
  final stages = AppWarmupState.initial().stages;
  final lines = <(String, Color)>[
    (r'$ tapload boot', c.textPrimary),
    for (var k = 0; k < stages.length; k++)
      if (f.progress >= (k + 1) / stages.length)
        ('[ ok ] ${stages[k].description.toLowerCase()}', c.primary)
      else if (f.progress >= k / stages.length)
        ('[ .. ] ${stages[k].description.toLowerCase()}', c.textPrimary)
      else
        ('[    ] ${stages[k].description.toLowerCase()}', c.textSecondary),
  ];
  // Hard cuts only: steps, no easing.
  final shown = ((f.introMs - 420) / 160).floor().clamp(0, lines.length + 2);
  final flicker = switch (f.introMs) {
    < 40 => 0.0,
    < 70 => 1.0,
    < 100 => 0.25,
    _ => 1.0,
  };
  return SplashScene(
    content: [
      Positioned(
        left: 18,
        top: 108,
        right: 18,
        child: Opacity(
          opacity: flicker,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var k = 0; k < math.min(shown, lines.length); k++)
                Text(
                  lines[k].$1,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: mono(lines[k].$2),
                ),
              if (shown > lines.length) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    for (var k = 0; k < 30; k++)
                      Container(
                        width: 8,
                        height: 10,
                        margin: const EdgeInsets.only(right: 2),
                        color: k < cells
                            ? c.primary
                            : c.textPrimary.withValues(alpha: 0.08),
                      ),
                    const SizedBox(width: 10),
                    Text(
                      '${(f.progress * 100).round()}%',
                      style: mono(c.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '› ${f.status.toLowerCase()}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: mono(c.textSecondary),
                ),
              ],
            ],
          ),
        ),
      ),
    ],
    seeds: [
      Positioned(
        left: f.rtl ? null : 18,
        right: f.rtl ? 18 : null,
        top: 54,
        child: Opacity(
          opacity: flicker,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name.substring(0, typed),
                style: mono(c.primary, weight: FontWeight.w700),
              ),
              // The block cursor stays until the shell takes over.
              Opacity(
                opacity: cursorOn && !f.exiting ? 1 : 0,
                child: Container(width: 8, height: 15, color: c.primary),
              ),
            ],
          ),
        ),
      ),
      // Exit: three slices jump sideways, then one flash frame.
      if (f.exitMs > 0 && f.exitMs < 120)
        for (final (y, dx) in const [(0.28, 14.0), (0.52, -22.0), (0.71, 9.0)])
          Positioned(
            left: dx,
            right: -dx,
            top: f.size.height * y,
            height: 6,
            child: ColoredBox(color: c.primary.withValues(alpha: 0.35)),
          ),
      if (f.exitMs >= 120 && f.exitMs < 170)
        Positioned.fill(
          child: ColoredBox(color: c.textPrimary.withValues(alpha: 0.08)),
        ),
    ],
  );
}

/// Nocturne: the rail's icons come out in a row, each in a ring that fills
/// in turn with the real progress, under the evening greeting; the icons
/// then file back into the rail.
SplashScene _nocturne(SplashFrame f) {
  final c = f.colors;
  const icons = [
    Icons.inbox_outlined,
    Icons.file_download_outlined,
    Icons.inventory_2_outlined,
    Icons.bar_chart_rounded,
    Icons.swap_horiz_rounded,
  ];
  final hour = DateTime.now().hour;
  final greeting = hour < 12
      ? f.l10n.nocturneGreetingMorning
      : hour < 18
      ? f.l10n.nocturneGreetingAfternoon
      : f.l10n.nocturneGreetingEvening;
  Offset pose(int k) => f.c(332 + 84.0 * k, 300);
  return SplashScene(
    backdrop: [
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, (f.c(0, 300).dy / f.size.height) * 2 - 1),
              radius: 0.9,
              colors: [
                c.primary.withValues(alpha: 0.16 * f.i(0, 900)),
                c.primary.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    ],
    content: [
      for (var k = 0; k < 5; k++)
        placed(
          pose(k),
          const Size(64, 64),
          Opacity(
            opacity: f.i(150 + 90.0 * k, 450 + 90.0 * k),
            child: CustomPaint(
              painter: _RingPainter(
                track: c.textPrimary.withValues(alpha: 0.08),
                arc: c.primary,
                value: (f.progress * 5 - k).clamp(0.0, 1.0),
              ),
            ),
          ),
        ),
      row(
        f,
        392,
        40,
        Opacity(
          opacity: f.i(500, 800),
          child: Text(
            greeting,
            textAlign: TextAlign.center,
            style: AppTypography.display(
              30,
              weight: FontWeight.w700,
            ).copyWith(color: c.textPrimary, height: 40 / 30),
          ),
        ),
      ),
      statusLine(f, 432, opacity: f.i(650, 950)),
    ],
    seeds: [
      for (var k = 0; k < 5; k++)
        seed(
          f.top(15.5, 108 + 52.0 * k, 44, 44),
          pose(k),
          1.4,
          f.e(40.0 * k, 400 + 40.0 * k, easeDesign),
          // Approximate twins of the rail icons: they hand over by fading.
          Opacity(
            opacity: f.i(150 + 90.0 * k, 450 + 90.0 * k) * (1 - f.e(380, 600)),
            child: Transform.scale(
              scale: f.i(150 + 90.0 * k, 450 + 90.0 * k, easePop),
              child: Icon(
                icons[k],
                size: 22,
                color: k == 0 ? c.primary : c.textSecondary,
              ),
            ),
          ),
        ),
    ],
  );
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.track,
    required this.arc,
    required this.value,
  });

  final Color track;
  final Color arc;
  final double value;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(center: size.center(Offset.zero), radius: 30);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(rect.center, 30, paint..color = track);
    if (value > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * value,
        false,
        paint..color = arc,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.arc != arc || old.track != track;
}

/// OLED: a scan line lights a dot-matrix arrow from its centre, the logo
/// (live dot + Doto word) sits under it with a 24-segment bar; the glyph
/// collapses into a zap line and the logo lands in the top bar.
SplashScene _oled(SplashFrame f) {
  const glyph = [
    '...#...',
    '...#...',
    '...#...',
    '...#...',
    '#..#..#',
    '.#.#.#.',
    '..###..',
    '...#...',
    '#######',
  ];
  final centre = f.c(500, 318);
  final collapse = 1 - f.e(0, 160, easeDesign);
  final segments = (f.progress * 24).round();
  final scanU = f.i(0, 700, easeSweep);
  final zapU = f.e(60, 360);
  return SplashScene(
    content: [
      placed(
        centre,
        const Size(7 * 16, 9 * 16),
        Transform.scale(
          scaleY: collapse,
          child: Stack(
            children: [
              for (var r = 0; r < 9; r++)
                for (var k = 0; k < 7; k++)
                  Positioned(
                    left: k * 16.0 + 3,
                    top: r * 16.0 + 3,
                    width: 10,
                    height: 10,
                    child: Opacity(
                      opacity: f.i(
                        120 +
                            55 *
                                math.sqrt(
                                  math.pow(k - 3, 2) + math.pow(r - 4, 2),
                                ),
                        260 +
                            55 *
                                math.sqrt(
                                  math.pow(k - 3, 2) + math.pow(r - 4, 2),
                                ),
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: glyph[r][k] == '#'
                              ? OledInk.ink
                              : OledInk.ink.withValues(alpha: 0.07),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
      for (final by in const [222.0, 560.0])
        placed(
          f.c(500, by),
          const Size(320, 1),
          Transform.scale(
            scaleX: f.i(200, 700, easeDesign),
            child: const ColoredBox(color: Color(0x1FFFFFFF)),
          ),
        ),
      statusLine(f, 520, opacity: f.i(600, 900)),
      placed(
        f.c(500, 543),
        const Size(24 * 10 - 4, 4),
        Opacity(
          opacity: f.i(650, 950),
          child: Row(
            textDirection: TextDirection.ltr,
            children: [
              for (var k = 0; k < 24; k++) ...[
                if (k > 0) const SizedBox(width: 4),
                Container(
                  width: 6,
                  height: 4,
                  color: k < segments ? OledInk.ink : const Color(0x24FFFFFF),
                ),
              ],
            ],
          ),
        ),
      ),
      if (scanU > 0 && scanU < 1)
        Positioned(
          left: 0,
          right: 0,
          top: 32 + (f.size.height - 32) * scanU,
          height: 1,
          child: const ColoredBox(color: Color(0x99F2F2F2)),
        ),
    ],
    seeds: [
      seed(
        f.top(40, 54, 124, 24),
        f.c(500, 462),
        1.5,
        f.e(0, 420, easeDesign),
        Opacity(
          opacity: f.i(500, 800),
          child: _line([
            Opacity(
              opacity: 0.55 + 0.45 * bump(f.loop * 1.5),
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: OledInk.ion,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text('tapload', style: oledDoto(24, height: 1)),
          ]),
        ),
      ),
      if (zapU > 0 && zapU < 1)
        placed(
          centre,
          Size(f.size.width, 1),
          Opacity(
            opacity: 1 - zapU,
            child: Transform.scale(
              scaleX: easeDesign.transform(math.min(1, zapU * 2)),
              child: const ColoredBox(color: Color(0xFFF2F2F2)),
            ),
          ),
        ),
    ],
  );
}

/// iOS: a glass tile settles on the ambient with a specular sweep and the
/// brand tile inside; the tile stretches into the glass sidebar while the
/// brand tile springs to its corner.
SplashScene _ios(SplashFrame f) {
  final c = f.colors;
  final p = f.e(0, 460, easeDesign);
  final tileRect = Rect.fromCenter(
    center: f.c(500, 340),
    width: 134,
    height: 134,
  );
  final glass = Rect.lerp(tileRect, f.top(15, 47, 230, 658), p)!;
  final settle = f.i(0, 520, easeSpring);
  final sweep = f.i(500, 1300, easeDesign);
  return SplashScene(
    backdrop: [
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-0.7, -0.8),
              radius: 1.1,
              colors: [
                c.primary.withValues(alpha: 0.32),
                c.primary.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0.8, 0.9),
              radius: 1,
              colors: [
                c.accent.withValues(alpha: 0.18),
                c.accent.withValues(alpha: 0),
              ],
            ),
          ),
        ),
      ),
    ],
    content: [
      _sheenBar(
        f,
        f.c(500, 433),
        const Size(134, 4),
        track: c.textPrimary.withValues(alpha: 0.12),
        fill: c.primary,
        reveal: f.i(400, 700, easeDesign),
      ),
      row(
        f,
        472,
        40,
        Opacity(
          opacity: f.i(500, 800),
          child: Text(
            'TapLoad',
            textAlign: TextAlign.center,
            style: AppTypography.display(
              30,
              weight: FontWeight.w700,
            ).copyWith(color: c.textPrimary, height: 40 / 30),
          ),
        ),
      ),
      statusLine(f, 509, opacity: f.i(650, 950)),
    ],
    seeds: [
      // The glass hands over to the real (blurred) sidebar by fading.
      Positioned.fromRect(
        rect: glass,
        child: Opacity(
          opacity: settle.clamp(0.0, 1.0) * (1 - f.e(300, 600)),
          child: Transform.scale(
            scale: 0.9 + 0.1 * settle,
            child: Container(
              decoration: BoxDecoration(
                color: c.glassFill,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: c.glassBorder),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: sweep > 0 && sweep < 1
                    ? Align(
                        alignment: Alignment(-1.6 + 3.2 * sweep, 0),
                        child: Transform.rotate(
                          angle: 0.5,
                          child: Container(
                            width: 40,
                            height: 260,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  c.glassHighlight.withValues(alpha: 0),
                                  c.glassHighlight,
                                  c.glassHighlight.withValues(alpha: 0),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
      seed(
        f.top(34, 66, 30, 30),
        f.c(500, 340),
        2.4,
        f.e(0, 420, easeSpring),
        Transform.scale(
          scale: f.i(150, 650, easeSpring),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(c.primary, Colors.white, 0.3)!,
                  Color.lerp(c.primary, Colors.black, 0.2)!,
                ],
              ),
            ),
            child: const Icon(
              Icons.download_rounded,
              size: 18,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ],
  );
}
