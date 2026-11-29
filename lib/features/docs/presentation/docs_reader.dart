import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tapload/core/design_system/design_skin.dart';
import 'package:tapload/core/design_system/foundation/spacing.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/l10n/l10n_ext.dart';

import 'scene/scene_stage.dart';

/// One tutorial, one step at a time: the scene with its annotations, the
/// step's title and text, progress dots, and a pinned Previous / Next bar.
class DocsReader extends StatefulWidget {
  const DocsReader({super.key, required this.tutorial, required this.onClose});

  final DocTutorial tutorial;
  final VoidCallback onClose;

  @override
  State<DocsReader> createState() => _DocsReaderState();
}

class _DocsReaderState extends State<DocsReader> {
  int _step = 0;

  int get _count => widget.tutorial.steps.length;

  void _go(int i) {
    if (i < 0 || i >= _count || i == _step) return;
    setState(() => _step = i);
  }

  void _next() => _step == _count - 1 ? widget.onClose() : _go(_step + 1);

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.escape) {
      widget.onClose();
    } else if (key == LogicalKeyboardKey.arrowRight) {
      _go(rtl ? _step - 1 : _step + 1);
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      _go(rtl ? _step + 1 : _step - 1);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = AppColors.of(context);
    final tutorial = widget.tutorial;
    final step = tutorial.steps[_step];
    final last = _step == _count - 1;
    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xs,
              AppSpacing.xxs,
              AppSpacing.m,
              0,
            ),
            child: Row(
              children: [
                IconButton(
                  tooltip: l10n.docsAllTutorials,
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: widget.onClose,
                ),
                Expanded(
                  child: Text(
                    tutorial.title(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Flexible(
                  child: Text(
                    l10n.docsStepOf(_step + 1, _count),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: c.textSecondary, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.m,
                AppSpacing.s,
                AppSpacing.m,
                AppSpacing.m,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: _stage(c, step)),
                  const SizedBox(height: AppSpacing.m),
                  Text(
                    step.title(l10n),
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    step.body(l10n),
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 15,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Center(child: _dots(c)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.m,
              AppSpacing.xs,
              AppSpacing.m,
              AppSpacing.m,
            ),
            child: Row(
              // Two halves: a long label (large text, Arabic) shrinks with an
              // ellipsis instead of overflowing a narrow phone.
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: _step > 0
                        ? TextButton(
                            onPressed: () => _go(_step - 1),
                            child: Text(
                              l10n.docsPrevious,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        : null,
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: FilledButton(
                      onPressed: _next,
                      child: Text(
                        last ? l10n.docsDone : l10n.docsNext,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stage(AppColors c, DocStep step) {
    final frame = designPanel(
      context,
      BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.border),
      ),
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640, maxHeight: 400),
      child: PerspectiveTilt(
        child: DecoratedBox(
          decoration: frame,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xs),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: KeyedSubtree(
                key: ValueKey(_step),
                child: ExcludeSemantics(
                  child: AspectRatio(
                    aspectRatio: step.size.size.aspectRatio,
                    child: SceneStage(
                      size: step.size,
                      scene: Builder(builder: step.scene),
                      annotations: step.annotations,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dots(AppColors c) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < _count; i++)
          Semantics(
            button: true,
            selected: i == _step,
            label: context.l10n.docsStepOf(i + 1, _count),
            excludeSemantics: true,
            onTap: () => _go(i),
            child: GestureDetector(
              key: ValueKey('doc-dot-$i'),
              behavior: HitTestBehavior.opaque,
              onTap: () => _go(i),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: i == _step ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _step ? c.primary : c.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
