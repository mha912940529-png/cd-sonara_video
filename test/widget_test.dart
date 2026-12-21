import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonara_video/core/theme/sonara_palette.dart';
import 'package:sonara_video/core/theme/sonara_themes.dart';
import 'package:sonara_video/services/settings_service.dart';
import 'package:sonara_video/services/theme_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SonaraThemes', () {
    test('يوجد 5 ثيمات بمعرفات فريدة', () {
      expect(SonaraThemes.all.length, 5);
      final ids = SonaraThemes.all.map((p) => p.id).toSet();
      expect(ids.length, 5);
    });

    test('الألوان مطابقة للمواصفات', () {
      expect(SonaraThemes.classicVinyl.background, const Color(0xFFF5F1E8));
      expect(SonaraThemes.classicVinyl.primary, const Color(0xFF1A1A1A));
      expect(SonaraThemes.blackGold.background, const Color(0xFF0A0A0A));
      expect(SonaraThemes.blackGold.accent, const Color(0xFFFFD700));
      expect(SonaraThemes.neonFuture.primary, const Color(0xFFFF2EDB));
      expect(SonaraThemes.neonFuture.accent, const Color(0xFF00F0FF));
      expect(SonaraThemes.glassDesign.surface, const Color(0x33FFFFFF));
      expect(SonaraThemes.midnightPurple.accent, const Color(0xFFC9A8FF));
    });

    test('byId يعيد الافتراضي عند معرف غير معروف', () {
      expect(SonaraThemes.byId('nope').id, 'black_gold');
      expect(SonaraThemes.byId(null).id, 'black_gold');
    });

    test('withDynamicColors يغيّر اللون المميز', () {
      final base = SonaraThemes.blackGold;
      final dynamic = base.withDynamicColors(
        vibrant: const Color(0xFF00AAFF),
        dominant: const Color(0xFF003355),
      );
      expect(dynamic.accent, isNot(base.accent));
      expect(dynamic.id, base.id);
    });

    test('toThemeData يبني ثيماً بالسطوع الصحيح', () {
      final light = SonaraThemes.toThemeData(
        SonaraThemes.classicVinyl,
        useGoogleFonts: false,
      );
      final dark = SonaraThemes.toThemeData(
        SonaraThemes.blackGold,
        useGoogleFonts: false,
      );
      expect(light.brightness, Brightness.light);
      expect(dark.brightness, Brightness.dark);
      expect(dark.scaffoldBackgroundColor, const Color(0xFF0A0A0A));
    });
  });

  group('SettingsService', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('اللغة الافتراضية عربية وتُحفظ عند التغيير', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = SettingsService(prefs);
      expect(service.languageCode, 'ar');
      await service.setLanguage('en');
      expect(service.languageCode, 'en');
      expect(SettingsService(prefs).languageCode, 'en');
    });

    test('لغة غير مدعومة تُتجاهل', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = SettingsService(prefs);
      await service.setLanguage('xx');
      expect(service.languageCode, 'ar');
    });
  });

  group('ThemeService', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('الثيم الافتراضي Black Gold ويُحفظ الاختيار', () async {
      final prefs = await SharedPreferences.getInstance();
      final service = ThemeService(prefs);
      expect(service.themeId, 'black_gold');
      await service.setTheme('neon_future');
      expect(service.themeId, 'neon_future');
      expect(ThemeService(prefs).themeId, 'neon_future');
    });
  });
}
