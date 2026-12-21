import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

class SettingsService extends ChangeNotifier {
  String _languageCode = 'ar';

  String get languageCode => _languageCode;
  bool get isArabic => _languageCode == 'ar';

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _languageCode = prefs.getString(AppConstants.prefLanguage) ?? 'ar';
    notifyListeners();
  }

  Future<void> setLanguage(String code) async {
    _languageCode = code;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefLanguage, code);
  }
}
