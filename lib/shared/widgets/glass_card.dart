import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:endvpn/shared/theme/app_theme.dart';

class LiquidBackground extends StatelessWidget {
  final Widget child;

  const LiquidBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: child,
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final double blur;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? borderColor;
  final List<Color>? gradientColors;
  final VoidCallback? onTap;
  final double elevation;

  const GlassCard({
    super.key,
    required this.child,
    this.blur = 0,
    this.borderRadius = 14,
    this.padding,
    this.borderColor,
    this.gradientColors,
    this.onTap,
    this.elevation = 0,
  });

  @override
  Widget build(BuildContext context) {
    final ext = Theme.of(context).extension<AppThemeExtension>()!;
    final decorated = Container(
      decoration: BoxDecoration(
        color: gradientColors == null ? ext.cardColor : null,
        gradient: gradientColors == null
            ? null
            : LinearGradient(colors: gradientColors!),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor ?? ext.borderColor),
        boxShadow: [
          if (elevation > 0)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: elevation * 2,
              offset: Offset(0, elevation),
            ),
        ],
      ),
      padding: padding ?? const EdgeInsets.all(20),
      child: child,
    );

    final content = RepaintBoundary(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: blur <= 0
            ? decorated
            : BackdropFilter(
                filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                child: decorated,
              ),
      ),
    );

    if (onTap == null) return content;
    return GestureDetector(onTap: onTap, child: content);
  }
}

class NeonGlassCard extends StatelessWidget {
  final Widget child;
  final Color glowColor;
  final double glowIntensity;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;

  const NeonGlassCard({
    super.key,
    required this.child,
    this.glowColor = AppColors.neonBlue,
    this.glowIntensity = 0.55,
    this.borderRadius = 30,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
          BoxShadow(
            color: glowColor.withValues(alpha: 0.10 * glowIntensity),
            blurRadius: 36,
            spreadRadius: -8,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.18),
                  glowColor.withValues(alpha: 0.10),
                  Colors.white.withValues(alpha: 0.055),
                ],
                stops: const [0.0, 0.48, 1.0],
              ),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.20),
                width: 1,
              ),
            ),
            padding: padding ?? const EdgeInsets.all(24),
            child: child,
          ),
        ),
      ),
    );
  }
}

class WarpTransitionBuilder {
  static Widget buildPageTransition({
    required Animation<double> animation,
    required Widget child,
  }) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = animation.value;
        return ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: (1 - t) * 12,
            sigmaY: (1 - t) * 6,
          ),
          child: Transform.scale(
            scale: 0.92 + (t * 0.08),
            child: Opacity(opacity: t, child: child),
          ),
        );
      },
      child: child,
    );
  }
}
