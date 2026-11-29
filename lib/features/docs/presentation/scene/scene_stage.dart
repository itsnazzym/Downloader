import 'package:flutter/material.dart';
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
class SceneAnchor extends StatefulWidget {
  const SceneAnchor({super.key, required this.name, required this.child});

  final String name;
  final Widget child;

  @override
  State<SceneAnchor> createState() => _SceneAnchorState();
}

class _SceneAnchorState extends State<SceneAnchor> {
  final GlobalKey _key = GlobalKey();

  void _measure() {
    if (!mounted) return;
    final anchors = _AnchorScope.maybeOf(context);
    final stage = anchors?.stageKey.currentContext?.findRenderObject();
    final box = _key.currentContext?.findRenderObject();
    if (anchors == null || stage is! RenderBox || box is! RenderBox) return;
    if (!box.hasSize || !stage.hasSize) return;
    // Measured against the stage box, inside the FittedBox, so the rect is
    // independent of the scale the stage is drawn at.
    final topLeft = box.localToGlobal(Offset.zero, ancestor: stage);
    anchors.report(widget.name, topLeft & box.size);
  }

  @override
  Widget build(BuildContext context) {
    // The scene is a fixed canvas, so its layout only moves with these two:
    // depending on them re-measures when the direction or text scale changes.
    Directionality.maybeOf(context);
    MediaQuery.maybeTextScalerOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    // A Container with only a child is that child: the key just lets us find
    // its render box.
    return Container(key: _key, child: widget.child);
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
