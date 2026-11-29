import 'package:flutter/material.dart';
import 'package:tapload/core/platform/platform_info.dart';
import 'package:tapload/core/theme/app_colors.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';

// Simplified replicas of TapLoad's screens, coloured from the active design.
// They take their texts from the caller so every label is localized.

/// The app window: title bar, a rail of neutral items, then [child].
class SceneWindow extends StatelessWidget {
  const SceneWindow({
    super.key,
    required this.child,
    this.railItems = 4,
    this.activeRail = 0,
  });

  final Widget child;
  final int railItems;
  final int activeRail;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: c.border),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 22,
            child: Row(
              children: [
                const SizedBox(width: 10),
                for (var i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 5),
                    child: CircleAvatar(
                      radius: 3.5,
                      backgroundColor: c.textDisabled,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 52,
                  margin: const EdgeInsetsDirectional.only(start: 8, bottom: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < railItems; i++)
                        Container(
                          width: 28,
                          height: 28,
                          margin: const EdgeInsets.only(bottom: 8),
                          decoration: BoxDecoration(
                            color: i == activeRail
                                ? c.primary.withValues(alpha: 0.9)
                                : c.surfaceHighlight,
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A phone in portrait.
class ScenePhone extends StatelessWidget {
  const ScenePhone({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.all(6),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.background,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: c.textSecondary, width: 3),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 56,
              height: 6,
              decoration: BoxDecoration(
                color: c.textDisabled,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The browser extension's popup frame.
class ScenePopup extends StatelessWidget {
  const ScenePopup({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.all(6),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: c.border),
        ),
        child: Column(
          children: [
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(13),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(radius: 10, backgroundColor: c.primary),
                  const SizedBox(width: 10),
                  Container(
                    width: 90,
                    height: 8,
                    decoration: BoxDecoration(
                      color: c.surfaceHighlight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(padding: const EdgeInsets.all(16), child: child),
            ),
          ],
        ),
      ),
    );
  }
}

/// A list row: optional leading, a title and subtitle, optional trailing.
class SceneRow extends StatelessWidget {
  const SceneRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.borderSubtle),
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            IconTheme(
              data: IconThemeData(color: c.textSecondary),
              child: leading!,
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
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
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: c.textSecondary, fontSize: 11),
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 10), trailing!],
        ],
      ),
    );
  }
}

class SceneButton extends StatelessWidget {
  const SceneButton(this.label, {super.key, this.primary = true});

  final String label;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: primary ? c.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: primary ? null : Border.all(color: c.border),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: TextStyle(
          color: primary ? c.onPrimary : c.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class SceneToggle extends StatelessWidget {
  const SceneToggle({super.key, this.on = true});

  final bool on;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      width: 34,
      height: 20,
      padding: const EdgeInsets.all(2),
      alignment: on
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      decoration: BoxDecoration(
        color: on ? c.primary : c.surfaceHighlight,
        borderRadius: BorderRadius.circular(10),
      ),
      child: CircleAvatar(
        radius: 8,
        backgroundColor: on ? c.onPrimary : c.textSecondary,
      ),
    );
  }
}

class SceneCard extends StatelessWidget {
  const SceneCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: c.border),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: c.textPrimary, fontSize: 13),
        child: child,
      ),
    );
  }
}

/// Pairing code digits, always read left to right.
class SceneCode extends StatelessWidget {
  const SceneCode(this.digits, {super.key});

  final String digits;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final d in digits.split(''))
            Container(
              width: 42,
              height: 54,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: c.surfaceHighlight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: c.border),
              ),
              child: Text(
                d,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A decorative QR-like square (not scannable).
class SceneQr extends StatelessWidget {
  const SceneQr({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.08),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const CustomPaint(painter: _QrPainter()),
    );
  }
}

class _QrPainter extends CustomPainter {
  const _QrPainter();

  static const _n = 11;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / _n;
    final paint = Paint()..color = const Color(0xFF111111);
    void finder(int x, int y) {
      canvas.drawRect(
        Rect.fromLTWH(x * cell, y * cell, 3 * cell, 3 * cell),
        paint,
      );
      canvas.drawRect(
        Rect.fromLTWH(
          (x + 0.7) * cell,
          (y + 0.7) * cell,
          1.6 * cell,
          1.6 * cell,
        ),
        Paint()..color = Colors.white,
      );
      canvas.drawRect(
        Rect.fromLTWH((x + 1) * cell, (y + 1) * cell, cell, cell),
        paint,
      );
    }

    finder(0, 0);
    finder(_n - 3, 0);
    finder(0, _n - 3);
    // Fixed pseudo-random modules (deterministic: the picture never changes).
    var seed = 7;
    for (var y = 0; y < _n; y++) {
      for (var x = 0; x < _n; x++) {
        final inFinder =
            (x < 4 && y < 4) || (x > _n - 5 && y < 4) || (x < 4 && y > _n - 5);
        seed = (seed * 1103515245 + 12345) & 0x7fffffff;
        if (!inFinder && seed % 3 != 0) {
          canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => false;
}

/// A grey placeholder line standing for text that does not matter.
class SceneBar extends StatelessWidget {
  const SceneBar({super.key, this.width = 80, this.height = 7});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.of(context).surfaceHighlight,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );
  }
}

/// A video thumbnail: a play glyph on a tinted tile, ticked when [selected].
class SceneThumb extends StatelessWidget {
  const SceneThumb({
    super.key,
    this.selected = false,
    this.width = 96,
    this.height = 60,
  });

  final bool selected;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: c.surfaceHighlight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected ? c.primary : c.borderSubtle,
          width: selected ? 2 : 1,
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              Icons.play_arrow_rounded,
              color: c.textSecondary,
              size: 24,
            ),
          ),
          if (selected)
            PositionedDirectional(
              top: 4,
              end: 4,
              child: CircleAvatar(
                radius: 8,
                backgroundColor: c.primary,
                child: Icon(Icons.check_rounded, size: 11, color: c.onPrimary),
              ),
            ),
        ],
      ),
    );
  }
}

/// The window on desktop, a phone on Android, for screens both share.
class SceneFrame extends StatelessWidget {
  const SceneFrame({super.key, required this.child, this.activeRail = 1});

  final Widget child;
  final int activeRail;

  @override
  Widget build(BuildContext context) => PlatformInfo.isMobile
      ? ScenePhone(child: child)
      : SceneWindow(activeRail: activeRail, child: child);
}

/// The canvas size matching [SceneFrame] on this platform.
DocSceneSize adaptiveSceneSize() =>
    PlatformInfo.isMobile ? DocSceneSize.phone : DocSceneSize.window;

/// The account name pill of the archive screen.
class SceneAccountPill extends StatelessWidget {
  const SceneAccountPill(this.name, {super.key, this.chevron = false});

  final String name;
  final bool chevron;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: c.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.account_circle_outlined, size: 16, color: c.primary),
          const SizedBox(width: 6),
          Text(
            name,
            maxLines: 1,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (chevron)
            Icon(Icons.expand_more_rounded, size: 16, color: c.textSecondary),
        ],
      ),
    );
  }
}
