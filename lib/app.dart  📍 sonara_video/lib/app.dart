import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/theme/sonara_themes.dart';
import 'screens/splash_screen.dart';
import 'services/settings_service.dart';
import 'services/theme_service.dart';

class SonaraVideoApp extends StatelessWidget {
  const SonaraVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = context.watch<ThemeService>();
    final settings = context.watch<SettingsService>();
    final palette = themeService.active;

    return MaterialApp(
      title: 'SONARA Video',
      debugShowCheckedModeBanner: false,
      theme: SonaraThemes.toThemeData(palette),
      locale: Locale(settings.languageCode),
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: settings.isArabic
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const SplashScreen(),
    );
  }
}
