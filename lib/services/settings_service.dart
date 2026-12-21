import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sonara_video/core/constants/app_constants.dart';

class SettingsService extends ChangeNotifier {
  SettingsService(this._prefs) {
    final saved = _prefs.getString(AppConstants.prefsLanguage);
    _languageCode = AppConstants.supportedLanguages.contains(saved)
        ? saved!
        : AppConstants.defaultLanguage;
  }

  final SharedPreferences _prefs;
  late String _languageCode;

  String get languageCode => _languageCode;
  Locale get locale => Locale(_languageCode);
  bool get isArabic => _languageCode == 'ar';

  Future<void> setLanguage(String code) async {
    if (!AppConstants.supportedLanguages.contains(code)) return;
    if (code == _languageCode) return;
    _languageCode = code;
    await _prefs.setString(AppConstants.prefsLanguage, code);
    notifyListeners();
  }

  Future<void> toggleLanguage() {
    return setLanguage(isArabic ? 'en' : 'ar');
  }
}
