import 'package:flutter/material.dart';

class SonaraPalette {
  final String id;
  final String name;

  final Color background;
  final Color surface;
  final Color surfaceAlt;

  final Color primary;
  final Color secondary;
  final Color accent;

  final Color textPrimary;
  final Color textSecondary;

  final List<Color> playerGradient;

  final bool isLight;
  final bool glass;

  const SonaraPalette({
    required this.id,
    required this.name,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.playerGradient,
    this.isLight = false,
    this.glass = false,
  });

  List<Color> get accentGradient => [primary, accent];

  SonaraPalette withDynamicColors({
    required Color dynPrimary,
    required Color dynSecondary,
    required Color dynAccent,
  }) {
    final hsl = HSLColor.fromColor(dynPrimary);
    final bg = hsl
        .withLightness((hsl.lightness * 0.25).clamp(0.03, 0.15))
        .withSaturation((hsl.saturation * 0.9).clamp(0.15, 0.70))
        .toColor();
    final surf = hsl
        .withLightness((hsl.lightness * 0.45).clamp(0.08, 0.28))
        .withSaturation((hsl.saturation * 0.8).clamp(0.10, 0.60))
        .toColor();

    return SonaraPalette(
      id: id,
      name: name,
      background: bg,
      surface: surf,
      surfaceAlt: surf,
      primary: _brighten(dynPrimary),
      secondary: dynSecondary,
      accent: dynAccent,
      textPrimary: Colors.white,
      textSecondary: Colors.white.withValues(alpha: 0.70),
      playerGradient: [
        bg,
        Color.lerp(bg, dynSecondary, 0.35)!,
        Color.lerp(bg, dynPrimary, 0.15)!,
      ],
      isLight: false,
      glass: glass,
    );
  }

  static Color _brighten(Color c) {
    if (c.computeLuminance() >= 0.25) return c;
    return HSLColor.fromColor(c).withLightness(0.55).toColor();
  }
}
