import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sonara_video/core/constants/app_constants.dart';
import 'package:sonara_video/core/theme/sonara_palette.dart';

class SonaraThemes {
  SonaraThemes._();

  static const SonaraPalette classicVinyl = SonaraPalette(
    id: 'classic_vinyl',
    nameEn: 'Classic Vinyl',
    nameAr: 'فينيل كلاسيكي',
    descriptionEn: 'Warm paper tones with a gold accent, inspired by vinyl sleeves.',
    descriptionAr: 'ألوان ورقية دافئة بلمسة ذهبية مستوحاة من أغلفة الفينيل.',
    brightness: Brightness.light,
    background: Color(0xFFF5F1E8),
    surface: Color(0xFFFFFDF8),
    primary: Color(0xFF1A1A1A),
    onPrimary: Color(0xFFF5F1E8),
    accent: Color(0xFFD4AF37),
    textPrimary: Color(0xFF1A1A1A),
    textSecondary: Color(0xFF6B6558),
  );

  static const SonaraPalette blackGold = SonaraPalette(
    id: 'black_gold',
    nameEn: 'Black Gold',
    nameAr: 'الأسود الذهبي',
    descriptionEn: 'Deep black with luxurious gold highlights.',
    descriptionAr: 'أسود عميق مع لمسات ذهبية فاخرة.',
    brightness: Brightness.dark,
    background: Color(0xFF0A0A0A),
    surface: Color(0xFF161616),
    primary: Color(0xFFD4AF37),
    onPrimary: Color(0xFF0A0A0A),
    accent: Color(0xFFFFD700),
    textPrimary: Color(0xFFF5EFD8),
    textSecondary: Color(0xFFA89F85),
  );

  static const SonaraPalette neonFuture = SonaraPalette(
    id: 'neon_future',
    nameEn: 'Neon Future',
    nameAr: 'نيون المستقبل',
    descriptionEn: 'Electric magenta and cyan on a deep night sky.',
    descriptionAr: 'ماجنتا وسماوي كهربائي على سماء ليلية عميقة.',
    brightness: Brightness.dark,
    background: Color(0xFF0D0221),
    surface: Color(0xFF1B0A3A),
    primary: Color(0xFFFF2EDB),
    onPrimary: Color(0xFF0D0221),
    accent: Color(0xFF00F0FF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFB9A8D9),
  );

  static const SonaraPalette glassDesign = SonaraPalette(
    id: 'glass_design',
    nameEn: 'Glass Design',
    nameAr: 'تصميم زجاجي',
    descriptionEn: 'Frosted glass panels with soft blue light.',
    descriptionAr: 'ألواح زجاجية شفافة بإضاءة زرقاء ناعمة.',
    brightness: Brightness.dark,
    background: Color(0xFF1C2530),
    surface: Color(0x33FFFFFF),
    primary: Color(0xFF8AB4F8),
    onPrimary: Color(0xFF0B1B33),
    accent: Color(0xFFB9D3FF),
    textPrimary: Color(0xFFF2F6FC),
    textSecondary: Color(0xFFA9B7C9),
    isGlass: true,
  );

  static const SonaraPalette midnightPurple = SonaraPalette(
    id: 'midnight_purple',
    nameEn: 'Midnight Purple',
    nameAr: 'بنفسجي منتصف الليل',
    descriptionEn: 'Calm violet tones for late-night editing.',
    descriptionAr: 'درجات بنفسجية هادئة للمونتاج الليلي.',
    brightness: Brightness.dark,
    background: Color(0xFF0F0A1E),
    surface: Color(0xFF1B1433),
    primary: Color(0xFF9D7BFF),
    onPrimary: Color(0xFF140A33),
    accent: Color(0xFFC9A8FF),
    textPrimary: Color(0xFFF1EBFF),
    textSecondary: Color(0xFFB3A6D1),
  );

  static const List<SonaraPalette> all = [
    classicVinyl,
    blackGold,
    neonFuture,
    glassDesign,
    midnightPurple,
  ];

  static SonaraPalette get defaultPalette => byId(AppConstants.defaultThemeId);

  static SonaraPalette byId(String? id) {
    for (final palette in all) {
      if (palette.id == id) return palette;
    }
    return blackGold;
  }

  static int indexOf(String? id) {
    final index = all.indexWhere((p) => p.id == id);
    return index < 0 ? all.indexOf(blackGold) : index;
  }

  static SonaraPalette? _cachedPalette;
  static ThemeData? _cachedTheme;

  static ThemeData toThemeData(SonaraPalette p, {bool useGoogleFonts = true}) {
    if (useGoogleFonts && identical(p, _cachedPalette) && _cachedTheme != null) {
      return _cachedTheme!;
    }

    final isDark = p.isDark;
    final scheme = ColorScheme(
      brightness: p.brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      secondary: p.accent,
      onSecondary: SonaraPalette.readableOn(p.accent),
      error: isDark ? const Color(0xFFFF6B6B) : const Color(0xFFB3261E),
      onError: isDark ? const Color(0xFF1A0000) : const Color(0xFFFFFFFF),
      surface: p.opaqueSurface,
      onSurface: p.textPrimary,
      onSurfaceVariant: p.textSecondary,
      outline: p.textSecondary.withValues(alpha: 0.5),
      outlineVariant: p.textSecondary.withValues(alpha: 0.25),
    );

    final baseText =
        ThemeData(brightness: p.brightness, useMaterial3: true).textTheme;
    final fontText =
        useGoogleFonts ? GoogleFonts.cairoTextTheme(baseText) : baseText;
    final text = fontText.apply(
      bodyColor: p.textPrimary,
      displayColor: p.textPrimary,
    );

    final buttonShape = const StadiumBorder();
    final buttonText = text.titleMedium?.copyWith(fontWeight: FontWeight.w700);

    final theme = ThemeData(
      useMaterial3: true,
      brightness: p.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      textTheme: text,
      primaryTextTheme: text,
      iconTheme: IconThemeData(color: p.textPrimary),
      dividerTheme: DividerThemeData(
        color: p.textSecondary.withValues(alpha: 0.2),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: text.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: p.textPrimary,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          minimumSize: const Size(64, 52),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          minimumSize: const Size(64, 52),
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.textPrimary,
          minimumSize: const Size(64, 52),
          shape: buttonShape,
          side: BorderSide(color: p.textSecondary.withValues(alpha: 0.5)),
          textStyle: buttonText,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? p.onPrimary
              : p.textSecondary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? p.primary
              : p.textSecondary.withValues(alpha: 0.25),
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: p.primary,
        contentTextStyle: text.bodyMedium?.copyWith(color: p.onPrimary),
      ),
    );

    if (useGoogleFonts) {
      _cachedPalette = p;
      _cachedTheme = theme;
    }
    return theme;
  }
}
