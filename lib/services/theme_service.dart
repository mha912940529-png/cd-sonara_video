import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/sonara_palette.dart';
import '../core/theme/sonara_themes.dart';

class ThemeService extends ChangeNotifier {
  SonaraPalette _base = SonaraThemes.midnightPurple;
  SonaraPalette _active = SonaraThemes.midnightPurple;
  bool _useDynamic = true;
  String? _artworkKey;

  SonaraPalette get base => _base;
  SonaraPalette get active => _active;
  bool get useDynamic => _useDynamic;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _base = SonaraThemes.byId(prefs.getString(AppConstants.prefThemeId));
    _useDynamic = prefs.getBool(AppConstants.prefUseDynamic) ?? true;
    _active = _base;
    notifyListeners();
  }

  Future<void> selectTheme(SonaraPalette palette) async {
    _base = palette;
    _active = palette;
    _artworkKey = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefThemeId, palette.id);
  }

  Future<void> setUseDynamic(bool value) async {
    _useDynamic = value;
    if (!value) _active = _base;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.prefUseDynamic, value);
  }

  Future<void> applyDynamicFromBytes({
    required String artworkKey,
    required Uint8List? bytes,
  }) async {
    if (!_useDynamic) return;
    if (_artworkKey == artworkKey) return;
    _artworkKey = artworkKey;

    if (bytes == null || bytes.isEmpty) {
      _active = _base;
      notifyListeners();
      return;
    }

    try {
      final gen = await PaletteGenerator.fromImageProvider(
        MemoryImage(bytes),
        maximumColorCount: 12,
      );
      final dominant =
          gen.dominantColor?.color ?? gen.vibrantColor?.color ?? _base.primary;
      final vibrant = gen.vibrantColor?.color ?? dominant;
      final muted =
          gen.mutedColor?.color ?? gen.darkMutedColor?.color ?? _base.secondary;
      final light = gen.lightVibrantColor?.color ??
          gen.lightMutedColor?.color ??
          _base.accent;

      _active = _base.withDynamicColors(
        dynPrimary: vibrant,
        dynSecondary: muted,
        dynAccent: light,
      );
      notifyListeners();
    } catch (_) {
      _active = _base;
      notifyListeners();
    }
  }

  void clearDynamicOverride() {
    _artworkKey = null;
    _active = _base;
    notifyListeners();
  }
}
