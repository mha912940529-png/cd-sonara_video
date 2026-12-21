import 'package:flutter/material.dart';
import '../core/theme/sonara_palette.dart';

class ThemePreviewCard extends StatelessWidget {
  final SonaraPalette palette;
  final bool selected;

  const ThemePreviewCard({
    super.key,
    required this.palette,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24, horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: palette.playerGradient,
        ),
        border: Border.all(
          color: selected
              ? palette.accent
              : Colors.white.withValues(alpha: 0.08),
          width: selected ? 2.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: palette.primary.withValues(alpha: 0.35),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.movie_filter,
                      color: palette.textPrimary, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'SONARA',
                    style: TextStyle(
                      color: palette.textPrimary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.more_horiz,
                      color: palette.textSecondary, size: 18),
                ],
              ),
              const Spacer(),
              Center(
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF050505),
                    boxShadow: [
                      BoxShadow(
                        color: palette.primary.withValues(alpha: 0.45),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 66,
                      height: 66,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(colors: palette.accentGradient),
                      ),
                      child: Icon(Icons.play_arrow,
                          color: palette.background, size: 34),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Text(
                palette.name,
                style: TextStyle(
                  color: palette.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'SONARA Video Theme',
                style: TextStyle(
                  color: palette.textSecondary,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.replay_10,
                      color: palette.textSecondary, size: 18),
                  Icon(Icons.skip_previous,
                      color: palette.textPrimary, size: 24),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: palette.accentGradient),
                      boxShadow: [
                        BoxShadow(
                          color: palette.primary.withValues(alpha: 0.55),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.play_arrow,
                        color: Colors.white, size: 24),
                  ),
                  Icon(Icons.skip_next,
                      color: palette.textPrimary, size: 24),
                  Icon(Icons.forward_10,
                      color: palette.textSecondary, size: 18),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
