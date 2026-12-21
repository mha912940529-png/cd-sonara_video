import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:sonara_video/core/theme/sonara_palette.dart';

class ThemePreviewCard extends StatelessWidget {
  const ThemePreviewCard({
    super.key,
    required this.palette,
    this.isSelected = false,
  });

  final SonaraPalette palette;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final name = isArabic ? p.nameAr : p.nameEn;

    return Container(
      decoration: BoxDecoration(
        color: p.background,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isSelected ? p.accent : p.textSecondary.withValues(alpha: 0.25),
          width: isSelected ? 3 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: p.primary.withValues(alpha: 0.28),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (p.isGlass) ..._glassBlobs(p),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: p.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        size: 16,
                        color: p.onPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: p.textPrimary.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 26),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  flex: 3,
                  child: _Panel(
                    palette: p,
                    child: Center(
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: p.accent,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: SonaraPalette.readableOn(p.accent),
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _Panel(
                  palette: p,
                  height: 38,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Row(
                      children: [
                        Expanded(flex: 3, child: _clip(p.primary)),
                        const SizedBox(width: 4),
                        Expanded(flex: 2, child: _clip(p.accent)),
                        const SizedBox(width: 4),
                        Expanded(flex: 3, child: _clip(p.primary)),
                        const SizedBox(width: 4),
                        Expanded(flex: 1, child: _clip(p.accent)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: _pill(p.primary)),
                    const SizedBox(width: 8),
                    Expanded(child: _pill(p.accent)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          if (isSelected)
            PositionedDirectional(
              top: 10,
              end: 10,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: p.accent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: SonaraPalette.readableOn(p.accent),
                ),
              ),
            ),
        ],
      ),
    );
  }

  static Widget _clip(Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  static Widget _pill(Color color) {
    return Container(
      height: 12,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  static List<Widget> _glassBlobs(SonaraPalette p) {
    return [
      Positioned(top: -30, left: -20, child: _blob(p.primary, 150)),
      Positioned(bottom: 40, right: -30, child: _blob(p.accent, 130)),
    ];
  }

  static Widget _blob(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: 0.55),
            color.withValues(alpha: 0),
          ],
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.palette,
    required this.child,
    this.height,
  });

  final SonaraPalette palette;
  final Widget child;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    final content = Container(
      height: height,
      decoration: BoxDecoration(
        color: palette.isGlass ? palette.surface : palette.opaqueSurface,
        borderRadius: radius,
        border: Border.all(
          color: palette.isGlass
              ? Colors.white.withValues(alpha: 0.2)
              : palette.textSecondary.withValues(alpha: 0.15),
        ),
      ),
      child: child,
    );

    if (!palette.isGlass) return content;

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: content,
      ),
    );
  }
}
