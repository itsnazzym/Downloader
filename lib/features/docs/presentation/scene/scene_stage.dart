import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';

import 'doc_annotation_layer.dart';

class _AnchorScope extends InheritedWidget {
  const _AnchorScope({required this.anchors, required super.child});

  final SceneAnchors anchors;

  static SceneAnchors? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_AnchorScope>()?.anchors;

  @override
  bool updateShouldNotify(_AnchorScope old) => old.anchors != anchors;
}

/// Marks an element of a scene so an annotation can point at it by [name].
/// Outside a [SceneStage] it is transparent.
class SceneAnchor extends StatelessWidget {
  const SceneAnchor({super.key, required this.name, required this.child});

  final String name;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final anchors = _AnchorScope.maybeOf(context);
    if (anchors == null) return child;
    return _AnchorBox(name: name, anchors: anchors, child: child);
  }
}

class _AnchorBox extends SingleChildRenderObjectWidget {
  const _AnchorBox({
    required this.name,
    required this.anchors,
    required super.child,
  });

  final String name;
  final SceneAnchors anchors;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderAnchor(name, anchors);

  @override
  void updateRenderObject(BuildContext context, _RenderAnchor renderObject) {
    renderObject
      ..name = name
      ..anchors = anchors;
  }
}

/// Reports its rectangle each time it is painted, so a relayout that does not
/// rebuild the anchor (a font swap, a changed sibling) is still picked up.
class _RenderAnchor extends RenderProxyBox {
  _RenderAnchor(this.name, this.anchors);

  String name;
  SceneAnchors anchors;
  bool _pending = false;

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);
    if (_pending) return;
    _pending = true;
    // Measured after the frame: layout and transforms are final by then.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _pending = false;
      if (!attached || !hasSize) return;
      final stage = anchors.stageKey.currentContext?.findRenderObject();
      if (stage is! RenderBox || !stage.hasSize) return;
      // Against the stage box, inside the FittedBox: independent of scale.
      anchors.report(name, localToGlobal(Offset.zero, ancestor: stage) & size);
    });
  }
}

/// A scene drawn on a fixed canvas, scaled uniformly to fit, with the
/// annotations of its step painted over it in the same coordinate space.
class SceneStage extends StatefulWidget {
  const SceneStage({
    super.key,
    required this.size,
    required this.scene,
    required this.annotations,
  });

  final DocSceneSize size;
  final Widget scene;
  final List<DocAnnotation> annotations;

  @override
  State<SceneStage> createState() => _SceneStageState();
}

class _SceneStageState extends State<SceneStage> {
  final GlobalKey _stageKey = GlobalKey();
  late final SceneAnchors _anchors = SceneAnchors(_stageKey);

  @override
  void dispose() {
    _anchors.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size.size;
    // A scene is a picture of the app: text scaling must not reflow it.
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          key: _stageKey,
          width: size.width,
          height: size.height,
          child: _AnchorScope(
            anchors: _anchors,
            child: Stack(
              children: [
                Positioned.fill(child: widget.scene),
                Positioned.fill(
                  child: DocAnnotationLayer(
                    annotations: widget.annotations,
                    anchors: _anchors,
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

/// Tilts its child a few degrees toward the pointer. The only 3D effect of
/// the Docs; absent when animations are reduced.
class PerspectiveTilt extends StatefulWidget {
  const PerspectiveTilt({super.key, required this.child});

  final Widget child;

  @override
  State<PerspectiveTilt> createState() => _PerspectiveTiltState();
}

class _PerspectiveTiltState extends State<PerspectiveTilt> {
  Offset _tilt = Offset.zero; // each axis in -1..1

  void _hover(PointerEvent e) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || box.size.isEmpty) return;
    final p = box.globalToLocal(e.position);
    setState(() {
      _tilt = Offset(
        (p.dx / box.size.width * 2 - 1).clamp(-1.0, 1.0),
        (p.dy / box.size.height * 2 - 1).clamp(-1.0, 1.0),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      return widget.child;
    }
    const maxAngle = 0.07; // ~4 degrees
    return MouseRegion(
      onHover: _hover,
      onExit: (_) => setState(() => _tilt = Offset.zero),
      child: TweenAnimationBuilder<Offset>(
        tween: Tween(begin: Offset.zero, end: _tilt),
        duration: const Duration(milliseconds: 160),
        builder: (context, t, child) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateX(-t.dy * maxAngle)
            ..rotateY(t.dx * maxAngle),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}
