import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sonara_video/core/constants/app_strings.dart';
import 'package:sonara_video/core/theme/sonara_palette.dart';
import 'package:sonara_video/core/theme/sonara_themes.dart';
import 'package:sonara_video/services/theme_service.dart';
import 'package:sonara_video/widgets/common/theme_preview_card.dart';

class ThemesScreen extends StatefulWidget {
  const ThemesScreen({super.key});

  @override
  State<ThemesScreen> createState() => _ThemesScreenState();
}

class _ThemesScreenState extends State<ThemesScreen> {
  late final PageController _controller;
  late int _index;

  @override
  void initState() {
    super.initState();
    final currentId = context.read<ThemeService>().themeId;
    _index = SonaraThemes.indexOf(currentId);
    _controller = PageController(viewportFraction: 0.68, initialPage: _index);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _apply(SonaraPalette palette) async {
    final service = context.read<ThemeService>();
    final messenger = ScaffoldMessenger.of(context);
    final message = AppStrings.t(context, 'themes_applied');
    await service.setTheme(palette.id);
    if (!mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _onCardTap(int i) {
    if (i == _index) {
      _apply(SonaraThemes.all[i]);
    } else {
      _controller.animateToPage(
        i,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<ThemeService>();
    final palette = service.palette;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final dir = isRtl ? -1.0 : 1.0;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final focused = SonaraThemes.all[_index];
    final isActive = focused.id == service.themeId;
    String t(String key) => AppStrings.t(context, key);

    return Scaffold(
      appBar: AppBar(title: Text(t('themes_title'))),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: SonaraThemes.all.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  final item = SonaraThemes.all[i];
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      var page = _index.toDouble();
                      if (_controller.hasClients &&
                          _controller.position.haveDimensions) {
                        page = _controller.page ?? page;
                      }
                      final delta = (i - page).clamp(-1.0, 1.0).toDouble();
                      final transform = Matrix4.identity()
                        ..setEntry(3, 2, 0.0012)
                        ..rotateY(-delta * 0.7 * dir)
                        ..scale(1.0 - delta.abs() * 0.12);
                      return Transform(
                        alignment: Alignment.center,
                        transform: transform,
                        child: Opacity(
                          opacity: 1.0 - delta.abs() * 0.35,
                          child: child,
                        ),
                      );
                    },
                    child: GestureDetector(
                      onTap: () => _onCardTap(i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 24,
                        ),
                        child: ThemePreviewCard(
                          palette: item,
                          isSelected: item.id == service.themeId,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < SonaraThemes.all.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == _index ? 22 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: i == _index
                          ? palette.accent
                          : palette.textSecondary.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Column(
                  key: ValueKey<String>(focused.id),
                  children: [
                    Text(
                      isArabic ? focused.nameAr : focused.nameEn,
                      style: TextStyle(
                        color: palette.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isArabic ? focused.descriptionAr : focused.descriptionEn,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: palette.textSecondary,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: isActive ? null : () => _apply(focused),
                  icon: Icon(
                    isActive ? Icons.check_circle_rounded : Icons.palette_rounded,
                  ),
                  label: Text(
                    isActive ? t('themes_active') : t('themes_apply'),
                  ),
                ),
              ),
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 24),
              value: service.dynamicEnabled,
              onChanged: service.setDynamicEnabled,
              title: Text(
                t('themes_dynamic'),
                style: TextStyle(
                  color: palette.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                t('themes_dynamic_hint'),
                style: TextStyle(color: palette.textSecondary, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
