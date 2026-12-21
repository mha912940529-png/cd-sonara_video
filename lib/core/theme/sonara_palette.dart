import 'package:flutter/material.dart';

@immutable
class SonaraPalette {
  const SonaraPalette({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.brightness,
    required this.background,
    required this.surface,
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    this.isGlass = false,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final String descriptionEn;
  final String descriptionAr;
  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color primary;
  final Color onPrimary;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final bool isGlass;

  bool get isDark => brightness == Brightness.dark;

  /// السطح بعد دمجه مع الخلفية (مهم للثيم الزجاجي ذي الشفافية).
  Color get opaqueSurface => Color.alphaBlend(surface, background);

  static Color readableOn(Color color) {
    return ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF111111);
  }

  SonaraPalette copyWith({
    Color? background,
    Color? surface,
    Color? primary,
    Color? onPrimary,
    Color? accent,
    Color? textPrimary,
    Color? textSecondary,
  }) {
    return SonaraPalette(
      id: id,
      nameEn: nameEn,
      nameAr: nameAr,
      descriptionEn: descriptionEn,
      descriptionAr: descriptionAr,
      brightness: brightness,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      accent: accent ?? this.accent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      isGlass: isGlass,
    );
  }

  /// يمزج ألوان الثيم مع ألوان مستخرجة من غلاف الفيديو/الألبوم.
  SonaraPalette withDynamicColors({
    Color? vibrant,
    Color? dominant,
    double strength = 0.5,
  }) {
    final seed = vibrant ?? dominant;
    if (seed == null) return this;

    final newAccent = Color.lerp(accent, seed, strength)!;
    final newPrimary = Color.lerp(primary, seed, strength * 0.6)!;
    final newBackground =
        dominant == null ? background : Color.lerp(background, dominant, 0.06)!;

    return copyWith(
      primary: newPrimary,
      onPrimary: readableOn(newPrimary),
      accent: newAccent,
      background: newBackground,
    );
  }
}
