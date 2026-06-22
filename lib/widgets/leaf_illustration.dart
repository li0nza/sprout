import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:plant/core/theme/app_theme.dart';

/// Lightweight built-in illustration: a soft glowing orb with a sprout glyph.
/// Used for empty states and image fallbacks (swap for a Lottie/SVG asset by
/// dropping a file in `assets/` and pointing this widget at it).
class LeafIllustration extends StatelessWidget {
  const LeafIllustration({
    super.key,
    this.size = 160,
    this.icon = Icons.eco_rounded,
    this.animate = true,
  });

  final double size;
  final IconData icon;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final orb = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [AppTheme.deepGreen, AppTheme.surfaceHigh],
          radius: 0.95,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreen.withValues(alpha: 0.35),
            blurRadius: 48,
            spreadRadius: 4,
          ),
        ],
      ),
      child: Icon(
        icon,
        size: size * 0.46,
        color: AppTheme.primaryGreen,
      ),
    );

    if (!animate) return orb;

    return orb
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(1.04, 1.04),
          duration: 2600.ms,
          curve: Curves.easeInOut,
        )
        .moveY(begin: 0, end: -8, duration: 2600.ms, curve: Curves.easeInOut);
  }
}
