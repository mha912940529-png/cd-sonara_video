import 'package:flutter/widgets.dart';

class AppStrings {
  AppStrings._();

  static String t(BuildContext context, String key) {
    return of(Localizations.localeOf(context).languageCode, key);
  }

  static String of(String languageCode, String key) {
    final entry = _values[key];
    if (entry == null) return key;
    return entry[languageCode] ?? entry['en'] ?? key;
  }

  static const Map<String, Map<String, String>> _values = {
    'home_welcome': {
      'ar': 'مرحباً بك في SONARA',
      'en': 'Welcome to SONARA',
    },
    'home_subtitle': {
      'ar': 'مشغّل ومحرّر فيديو احترافي يعمل بدون إنترنت',
      'en': 'A professional offline video player and editor',
    },
    'tile_library': {'ar': 'مكتبة الفيديو', 'en': 'Video Library'},
    'tile_library_sub': {
      'ar': 'كل فيديوهاتك في مكان واحد',
      'en': 'All your videos in one place',
    },
    'tile_editor': {'ar': 'المحرر', 'en': 'Editor'},
    'tile_editor_sub': {
      'ar': 'قص وتقسيم وتأثيرات',
      'en': 'Trim, split and effects',
    },
    'tile_templates': {'ar': 'القوالب', 'en': 'Templates'},
    'tile_templates_sub': {
      'ar': 'ابدأ بقالب جاهز',
      'en': 'Start from a template',
    },
    'tile_ai': {'ar': 'AI Studio', 'en': 'AI Studio'},
    'tile_ai_sub': {'ar': 'أدوات ذكية (Pro)', 'en': 'Smart tools (Pro)'},
    'tile_themes': {'ar': 'الثيمات', 'en': 'Themes'},
    'tile_themes_sub': {'ar': '5 ثيمات فاخرة', 'en': '5 premium themes'},
    'tile_language': {'ar': 'اللغة', 'en': 'Language'},
    'tile_language_sub': {'ar': 'العربية / English', 'en': 'العربية / English'},
    'coming_soon': {'ar': 'قريباً', 'en': 'Soon'},
    'coming_soon_message': {
      'ar': 'هذه الميزة ستتوفر في مرحلة قادمة',
      'en': 'This feature arrives in an upcoming phase',
    },
    'themes_title': {'ar': 'الثيمات', 'en': 'Themes'},
    'themes_apply': {'ar': 'تطبيق الثيم', 'en': 'Apply theme'},
    'themes_active': {'ar': 'الثيم الحالي', 'en': 'Active theme'},
    'themes_applied': {'ar': 'تم تطبيق الثيم', 'en': 'Theme applied'},
    'themes_dynamic': {'ar': 'ألوان ديناميكية', 'en': 'Dynamic colors'},
    'themes_dynamic_hint': {
      'ar': 'تتكيّف ألوان الواجهة مع غلاف الفيديو أثناء التشغيل (تُفعَّل في مرحلة المشغّل)',
      'en': 'UI colors adapt to the video artwork during playback (enabled in the player phase)',
    },
    'tooltip_themes': {'ar': 'الثيمات', 'en': 'Themes'},
    'tooltip_language': {'ar': 'تغيير اللغة', 'en': 'Change language'},
  };
}
