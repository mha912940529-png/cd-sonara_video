class AppConstants {
  AppConstants._();

  static const String appName = 'SONARA Video Studio';
  static const String logoText = 'SONARA VIDEO';
  static const String packageName = 'com.sonara.video';
  static const String appVersion = '1.0.0';

  static const String prefsThemeId = 'sonara.theme_id';
  static const String prefsDynamicColors = 'sonara.dynamic_colors';
  static const String prefsLanguage = 'sonara.language';

  static const String defaultThemeId = 'black_gold';
  static const String defaultLanguage = 'ar';
  static const List<String> supportedLanguages = ['ar', 'en'];

  static const Duration splashDuration = Duration(milliseconds: 2800);
  static const Duration splashAnimation = Duration(milliseconds: 1600);
  static const Duration pageTransition = Duration(milliseconds: 600);
}
