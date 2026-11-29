import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/features/docs/presentation/doc_marker.dart';

/// The rectangles of the named anchors of one stage, in the stage's own
/// (unscaled) coordinate space.
class SceneAnchors extends ChangeNotifier {
  SceneAnchors(this.stageKey);

  /// Key of the fixed-size box every rect is measured against.
  final GlobalKey stageKey;
  final Map<String, Rect> rects = {};

  void report(String name, Rect rect) {
    if (rects[name] == rect) return;
    rects[name] = rect;
    notifyListeners();
  }
}

/// Where a badge sits on its target: the top-end corner.
Offset badgeCenterFor(Rect rect, TextDirection direction) =>
    direction == TextDirection.rtl ? rect.topLeft : rect.topRight;

/// Draws the annotations of one step over a scene: rings trace themselves,
/// arrows follow, badges pop, one after the other.
class DocAnnotationLayer extends StatefulWidget {
  const DocAnnotationLayer({
    super.key,
    required this.annotations,
    required this.anchors,
  });

  final List<DocAnnotation> annotations;
  final SceneAnchors anchors;

  @override
  State<DocAnnotationLayer> createState() => DocAnnotationLayerState();
}

class DocAnnotationLayerState extends State<DocAnnotationLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  bool _started = false;

  @visibleForTesting
  double get progress => _controller.value;

  @visibleForTesting
  Map<String, Rect> get resolvedRects => widget.anchors.rects;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener((status) {
      // Jumping to 1 (reduced animations) also completes: that path is
      // checked after the first frame instead.
      if (status == AnimationStatus.completed && mounted && !_reduced) {
        _checkAnchors();
      }
    });
    _checkAnchorsAfterFrame();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reduced) {
      _controller.value = 1;
    } else if (!_started) {
      _controller.forward();
    }
    _started = true;
  }

  @override
  void didUpdateWidget(DocAnnotationLayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.annotations, widget.annotations)) {
      _checkAnchorsAfterFrame();
      if (_reduced) {
        _controller.value = 1;
      } else {
        _controller.forward(from: 0);
      }
    }
  }

  bool get _reduced => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  // An anchor reports once it has been painted, and a step that fades in is
  // not painted at first: the check runs when the animation ends, or right
  // after the first frame when animations are reduced (the annotations are
  // then final at once).
  void _checkAnchorsAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scheduleMicrotask(() {
        if (mounted && _reduced) _checkAnchors();
      });
    });
  }

  void _checkAnchors() {
    for (final a in widget.annotations) {
      if (widget.anchors.rects.containsKey(a.anchor)) continue;
      // Debug only; release builds simply draw nothing for it.
      assert(() {
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: AssertionError(
              'unknown anchor "${a.anchor}" in a documentation step',
            ),
            library: 'docs',
          ),
        );
        return true;
      }());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = docMarkerColor(AppColors.of(context).preset);
    final direction = Directionality.of(context);
    final fontFamily = Theme.of(context).textTheme.bodyMedium?.fontFamily;
    return IgnorePointer(
      child: ListenableBuilder(
        listenable: Listenable.merge([_controller, widget.anchors]),
        builder: (context, _) => CustomPaint(
          size: Size.infinite,
          painter: _AnnotationPainter(
            annotations: widget.annotations,
            rects: widget.anchors.rects,
            progress: _controller.value,
            color: color,
            direction: direction,
            fontFamily: fontFamily,
          ),
        ),
      ),
    );
  }
}

class _AnnotationPainter extends CustomPainter {
  _AnnotationPainter({
    required this.annotations,
    required this.rects,
    required this.progress,
    required this.color,
    required this.direction,
    required this.fontFamily,
  });

  final List<DocAnnotation> annotations;
  final Map<String, Rect> rects;
  final double progress;
  final Color color;
  final TextDirection direction;
  final String? fontFamily;

  @override
  void paint(Canvas canvas, Size size) {
    final n = annotations.length;
    for (var i = 0; i < n; i++) {
      final a = annotations[i];
      final rect = rects[a.anchor];
      if (rect == null) continue; // release builds skip a missing anchor
      // Each annotation animates over half of the timeline, staggered.
      final delay = n <= 1 ? 0.0 : i * (0.5 / (n - 1));
      final t = ((progress - delay) / 0.5).clamp(0.0, 1.0);
      if (t <= 0) continue;
      switch (a) {
        case DocRing():
          _ring(canvas, rect.inflate(a.padding), t);
        case DocArrow():
          _arrow(canvas, rect, a.from, t);
        case DocBadge():
          _badge(canvas, rect, a.number, t);
      }
    }
  }

  Paint get _stroke => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.5
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  void _ring(Canvas canvas, Rect rect, double t) {
    final radius = math.min(rect.shortestSide / 2, 14.0);
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * t), _stroke);
    }
  }

  void _arrow(Canvas canvas, Rect target, DocArrowFrom from, double t) {
    const gap = 6.0;
    const reach = 54.0;
    final rtl = direction == TextDirection.rtl;
    final side = switch (from) {
      DocArrowFrom.start => rtl ? DocArrowFrom.end : DocArrowFrom.start,
      DocArrowFrom.end => rtl ? DocArrowFrom.start : DocArrowFrom.end,
      _ => from,
    };
    final (Offset end, Offset dir) = switch (side) {
      DocArrowFrom.top => (
        Offset(target.center.dx, target.top - gap),
        const Offset(0, 1),
      ),
      DocArrowFrom.bottom => (
        Offset(target.center.dx, target.bottom + gap),
        const Offset(0, -1),
      ),
      DocArrowFrom.start => (
        Offset(target.left - gap, target.center.dy),
        const Offset(1, 0),
      ),
      _ => (Offset(target.right + gap, target.center.dy), const Offset(-1, 0)),
    };
    final start = end - dir * reach;
    final tip = Offset.lerp(start, end, Curves.easeOut.transform(t))!;
    final paint = _stroke;
    canvas.drawLine(start, tip, paint);
    if (t >= 0.85) {
      final head = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round;
      final back = -dir;
      final perp = Offset(-dir.dy, dir.dx);
      canvas.drawLine(tip, tip + back * 9 + perp * 6, head);
      canvas.drawLine(tip, tip + back * 9 - perp * 6, head);
    }
  }

  void _badge(Canvas canvas, Rect rect, int number, double t) {
    final center = badgeCenterFor(rect, direction);
    final scale = Curves.easeOutBack.transform(t);
    const r = 11.0;
    canvas.drawCircle(center, r * scale, Paint()..color = color);
    if (t < 0.6) return;
    final on = color.computeLuminance() > 0.5 ? Colors.black : Colors.white;
    final tp = TextPainter(
      text: TextSpan(
        text: '$number',
        style: TextStyle(
          color: on,
          fontFamily: fontFamily,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_AnnotationPainter old) => true;
}
