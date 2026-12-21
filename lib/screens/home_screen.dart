import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sonara_video/core/constants/app_constants.dart';
import 'package:sonara_video/core/constants/app_strings.dart';
import 'package:sonara_video/core/theme/sonara_palette.dart';
import 'package:sonara_video/screens/themes_screen.dart';
import 'package:sonara_video/services/settings_service.dart';
import 'package:sonara_video/services/theme_service.dart';
import 'package:sonara_video/widgets/common/sonara_logo.dart';

class _TileData {
  const _TileData({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
    this.onTap,
  });

  final IconData icon;
  final String titleKey;
  final String subtitleKey;
  final VoidCallback? onTap;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<ThemeService>().palette;
    final settings = context.watch<SettingsService>();
    String t(String key) => AppStrings.t(context, key);

    final tiles = <_TileData>[
      const _TileData(
        icon: Icons.video_library_rounded,
        titleKey: 'tile_library',
        subtitleKey: 'tile_library_sub',
      ),
      const _TileData(
        icon: Icons.content_cut_rounded,
        titleKey: 'tile_editor',
        subtitleKey: 'tile_editor_sub',
      ),
      const _TileData(
        icon: Icons.dashboard_customize_rounded,
        titleKey: 'tile_templates',
        subtitleKey: 'tile_templates_sub',
      ),
      const _TileData(
        icon: Icons.auto_awesome_rounded,
        titleKey: 'tile_ai',
        subtitleKey: 'tile_ai_sub',
      ),
      _TileData(
        icon: Icons.palette_rounded,
        titleKey: 'tile_themes',
        subtitleKey: 'tile_themes_sub',
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ThemesScreen()),
        ),
      ),
      _TileData(
        icon: Icons.translate_rounded,
        titleKey: 'tile_language',
        subtitleKey: 'tile_language_sub',
        onTap: settings.toggleLanguage,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.logoText),
        actions: [
          IconButton(
            tooltip: t('tooltip_language'),
            icon: const Icon(Icons.translate_rounded),
            onPressed: settings.toggleLanguage,
          ),
          IconButton(
            tooltip: t('tooltip_themes'),
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ThemesScreen()),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: palette.accent.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                children: [
                  const SonaraLogo(size: 72, showText: false),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t('home_welcome'),
                          style: TextStyle(
                            color: palette.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          t('home_subtitle'),
                          style: TextStyle(
                            color: palette.textSecondary,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.05,
              children: [
                for (final tile in tiles)
                  _FeatureTile(data: tile, palette: palette),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.data, required this.palette});

  final _TileData data;
  final SonaraPalette palette;

  @override
  Widget build(BuildContext context) {
    final available = data.onTap != null;
    final title = AppStrings.t(context, data.titleKey);
    final subtitle = AppStrings.t(context, data.subtitleKey);

    void showSoon() {
      final message = AppStrings.t(context, 'coming_soon_message');
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }

    return Material(
      color: palette.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: palette.textSecondary.withValues(alpha: 0.2)),
      ),
      child: InkWell(
        onTap: available ? data.onTap : showSoon,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: palette.accent.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(data.icon, color: palette.accent),
                  ),
                  if (!available)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: palette.textSecondary.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        AppStrings.t(context, 'coming_soon'),
                        style: TextStyle(
                          color: palette.textSecondary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: palette.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: palette.textSecondary,
                  fontSize: 12,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
