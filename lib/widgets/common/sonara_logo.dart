import 'package:flutter/material.dart';
import 'package:sonara_video/core/constants/app_constants.dart';

class SonaraLogo extends StatelessWidget {
  const SonaraLogo({
    super.key,
    this.size = 120,
    this.showText = true,
  });

  final double size;
  final bool showText;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ring = scheme.secondary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF0A0A0A),
            border: Border.all(color: ring, width: size * 0.025),
            boxShadow: [
              BoxShadow(
                color: ring.withValues(alpha: 0.35),
                blurRadius: size * 0.25,
                spreadRadius: size * 0.01,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.play_arrow_rounded,
              color: Colors.white,
              size: size * 0.55,
            ),
          ),
        ),
        if (showText) ...[
          SizedBox(height: size * 0.18),
          Text(
            AppConstants.logoText,
            style: TextStyle(
              fontSize: size * 0.16,
              fontWeight: FontWeight.w800,
              letterSpacing: size * 0.035,
              color: scheme.onSurface,
            ),
          ),
        ],
      ],
    );
  }
}
