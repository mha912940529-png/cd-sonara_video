import 'package:flutter/material.dart';
import 'sonara_palette.dart';

class SonaraThemes {
  static const classicVinyl = SonaraPalette(
    id: 'classic_vinyl',
    name: 'Classic Vinyl',
    background: Color(0xFFF5F1E8),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFE8E1D5),
    primary: Color(0xFF1A1A1A),
    secondary: Color(0xFF6B4A2E),
    accent: Color(0xFF8B5E3C),
    textPrimary: Color(0xFF1A1A1A),
    textSecondary: Color(0xFF6B6B6B),
    playerGradient: [Color(0xFFF5F1E8), Color(0xFFE8E1D5)],
    isLight: true,
  );

  static const blackGold = SonaraPalette(
    id: 'black_gold',
    name: 'Black Gold',
    background: Color(0xFF0A0A0A),
    surface: Color(0xFF1A1A1A),
    surfaceAlt: Color(0xFF222222),
    primary: Color(0xFFD4AF37),
    secondary: Color(0xFF8B6914),
    accent: Color(0xFFFFD700),
    textPrimary: Color(0xFFF5F5F5),
    textSecondary: Color(0xFF9E9E9E),
    playerGradient: [Color(0xFF0A0A0A), Color(0xFF1A1A1A)],
  );

  static const neonFuture = SonaraPalette(
    id: 'neon_future',
    name: 'Neon Future',
    background: Color(0xFF0D0221),
    surface: Color(0xFF1B0A3A),
    surfaceAlt: Color(0xFF2A0F5C),
    primary: Color(0xFFFF2EDB),
    secondary: Color(0xFF7B2CBF),
    accent: Color(0xFF00F0FF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFB8A9E0),
    playerGradient: [Color(0xFF0D0221), Color(0xFF2A0F5C)],
  );

  static const glassDesign = SonaraPalette(
    id: 'glass_design',
    name: 'Glass Design',
    background: Color(0xFF1C2530),
    surface: Color(0x33FFFFFF),
    surfaceAlt: Color(0x22FFFFFF),
    primary: Color(0xFF8AB4F8),
    secondary: Color(0xFF6D4BA8),
    accent: Color(0xFFB3D4FF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xCCFFFFFF),
    playerGradient: [Color(0xFF3A6EA5), Color(0xFF6D4BA8), Color(0xFF1C2530)],
    glass: true,
  );

  static const midnightPurple = SonaraPalette(
    id: 'midnight_purple',
    name: 'Midnight Purple',
    background: Color(0xFF0F0A1E),
    surface: Color(0xFF1E1436),
    surfaceAlt: Color(0xFF2D1F52),
    primary: Color(0xFF9D7BFF),
    secondary: Color(0xFF5B3AB8),
    accent: Color(0xFFC9A8FF),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFB8A8D8),
    playerGradient: [Color(0xFF0F0A1E), Color(0xFF2D1F52)],
  );

  static const List<SonaraPalette> all = [
    classicVinyl,
    blackGold,
    neonFuture,
    glassDesign,
    midnightPurple,
  ];

  static SonaraPalette byId(String? id) {
    return all.firstWhere(
      (p) => p.id == id,
      orElse: () => midnightPurple,
    );
  }

  static ThemeData toThemeData(SonaraPalette p) {
    final base = p.isLight ? Brightness.light : Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: p.primary,
      brightness: base,
      primary: p.primary,
      secondary: p.accent,
      surface: p.surface,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: base,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      canvasColor: p.background,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: p.textPrimary,
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: p.textPrimary),
        bodyMedium: TextStyle(color: p.textPrimary),
        bodySmall: TextStyle(color: p.textSecondary),
      ),
      iconTheme: IconThemeData(color: p.textPrimary),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
