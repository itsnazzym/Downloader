import 'package:flutter/material.dart';
import 'package:tapload/core/theme/theme_presets.dart';

/// WCAG contrast ratio between two opaque colours.
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

/// The annotation colour of a design: its accent, nudged toward white (dark
/// surfaces) or black (light ones) until it reads at 3:1 on both the scene
/// surface and background.
Color docMarkerColor(ThemePreset preset) {
  final dark =
      preset.background.computeLuminance() < 0.5 &&
      preset.surface.computeLuminance() < 0.5;
  final target = dark ? Colors.white : Colors.black;
  for (var step = 0; step <= 20; step++) {
    final c = Color.lerp(preset.accent, target, step * 0.05)!;
    if (contrastRatio(c, preset.surface) >= 3 &&
        contrastRatio(c, preset.background) >= 3) {
      return c;
    }
  }
  return target;
}
