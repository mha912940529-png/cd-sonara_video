import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/sonara_themes.dart';
import '../services/theme_service.dart';
import '../widgets/theme_preview_card.dart';

class ThemesScreen extends StatefulWidget {
  const ThemesScreen({super.key});

  @override
  State<ThemesScreen> createState() => _ThemesScreenState();
}

class _ThemesScreenState extends State<ThemesScreen> {
  late PageController _controller;
  late int _index;

  @override
  void initState() {
    super.initState();
    final currentId = context.read<ThemeService>().base.id;
    _index = SonaraThemes.all.indexWhere((p) => p.id == currentId);
    if (_index < 0) _index = 0;
    _controller = PageController(
      viewportFraction: 0.62,
      initialPage: _index,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeService = context.watch<ThemeService>();
    final selected = SonaraThemes.all[_index];

    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Themes',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: SonaraThemes.all.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (context, i) {
                final palette = SonaraThemes.all[i];
                return AnimatedBuilder(
                  animation: _controller,
                  child: ThemePreviewCard(
                    palette: palette,
                    selected: i == _index,
                  ),
                  builder: (context, child) {
                    double page = _index.toDouble();
                    if (_controller.hasClients &&
                        _controller.position.haveDimensions) {
                      page = _controller.page ?? _index.toDouble();
                    }
                    final diff = i - page;
                    final angle = diff * -0.42;
                    final scale = 1 - (diff.abs() * 0.20).clamp(0.0, 0.35);
                    final translateY = diff.abs() * 48;

                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.0012)
                        ..translate(0.0, translateY)
                        ..rotateY(angle)
                        ..scale(scale),
                      child: child,
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              children: [
                Text(
                  selected.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Swipe to preview · Tap apply to use',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selected.primary,
                    foregroundColor:
                        selected.isLight ? Colors.black : Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 56, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () async {
                    await themeService.selectTheme(selected);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${selected.name} applied'),
                        behavior: SnackBarBehavior.floating,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  child: const Text(
                    'Apply Theme',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
