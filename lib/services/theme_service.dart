import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonara_video/core/constants/app_constants.dart';
import 'package:sonara_video/core/theme/sonara_palette.dart';
import 'package:sonara_video/core/theme/sonara_themes.dart';

class ThemeService extends ChangeNotifier {
  ThemeService(this._prefs) {
    _base = SonaraThemes.byId(_prefs.getString(AppConstants.prefsThemeId));
    _dynamicEnabled = _prefs.getBool(AppConstants.prefsDynamicColors) ?? false;
    _effective = _base;
  }

  final SharedPreferences _prefs;
  late SonaraPalette _base;
  late SonaraPalette _effective;
  bool _dynamicEnabled = false;
  Color? _vibrant;
  Color? _dominant;

  /// الثيم المختار كما هو (بدون ألوان ديناميكية).
  SonaraPalette get basePalette => _base;

  /// الثيم الفعّال (مع الألوان الديناميكية إن كانت مفعّلة).
  SonaraPalette get palette => _effective;

  String get themeId => _base.id;
  bool get dynamicEnabled => _dynamicEnabled;

  void _rebuild() {
    if (_dynamicEnabled && (_vibrant != null || _dominant != null)) {
      _effective = _base.withDynamicColors(
        vibrant: _vibrant,
        dominant: _dominant,
      );
    } else {
      _effective = _base;
    }
  }

  Future<void> setTheme(String id) async {
    final next = SonaraThemes.byId(id);
    if (next.id == _base.id) return;
    _base = next;
    _rebuild();
    notifyListeners();
    await _prefs.setString(AppConstants.prefsThemeId, next.id);
  }

  Future<void> setDynamicEnabled(bool value) async {
    if (value == _dynamicEnabled) return;
    _dynamicEnabled = value;
    _rebuild();
    notifyListeners();
    await _prefs.setBool(AppConstants.prefsDynamicColors, value);
  }

  /// يستخرج الألوان من صورة (غلاف الفيديو مثلاً) ويطبقها إن كان الوضع مفعلاً.
  Future<void> updateDynamicColorsFromImage(ImageProvider image) async {
    try {
      final generator = await PaletteGenerator.fromImageProvider(
        image,
        maximumColorCount: 12,
      );
      _vibrant = generator.vibrantColor?.color;
      _dominant = generator.dominantColor?.color;
      _rebuild();
      notifyListeners();
    } catch (_) {
      // فشل استخراج الألوان لا يجب أن يكسر الواجهة.
    }
  }

  void clearDynamicColors() {
    if (_vibrant == null && _dominant == null) return;
    _vibrant = null;
    _dominant = null;
    _rebuild();
    notifyListeners();
  }
}
