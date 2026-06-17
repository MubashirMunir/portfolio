import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadiusGeometry borderRadius;
  final Color? backgroundColor;
  final double blur;
  final bool hasShadow;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = const BorderRadius.all(Radius.circular(28)),
    this.backgroundColor,
    this.blur = 22,
    this.hasShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            gradient: AppColors.glassGradient,
            color: backgroundColor ?? AppColors.card.withOpacity(.58),
            borderRadius: borderRadius,
            border: Border.all(color: AppColors.secondary.withOpacity(.18)),
            boxShadow: hasShadow
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(.22),
                      blurRadius: 44,
                      offset: const Offset(0, 22),
                    ),
                    BoxShadow(
                      color: AppColors.pink.withOpacity(.12),
                      blurRadius: 70,
                      offset: const Offset(-18, 12),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(.38),
                      blurRadius: 34,
                      offset: const Offset(0, 18),
                    ),
                  ]
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
