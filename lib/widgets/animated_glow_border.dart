import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class AnimatedGlowBorder extends StatefulWidget {
  final Widget child;
  final double radius;
  final double strokeWidth;

  const AnimatedGlowBorder({
    super.key,
    required this.child,
    this.radius = 36,
    this.strokeWidth = 1.8,
  });

  @override
  State<AnimatedGlowBorder> createState() => AnimatedGlowBorderState();
}

class AnimatedGlowBorderState extends State<AnimatedGlowBorder> with SingleTickerProviderStateMixin {
  late final AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(vsync: this, duration: const Duration(seconds: 5))..repeat();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      child: widget.child,
      builder: (context, child) {
        return CustomPaint(
          foregroundPainter: GlowBorderPainter(
            progress: animationController.value,
            radius: widget.radius,
            strokeWidth: widget.strokeWidth,
          ),
          child: child,
        );
      },
    );
  }
}

class GlowBorderPainter extends CustomPainter {
  final double progress;
  final double radius;
  final double strokeWidth;

  GlowBorderPainter({required this.progress, required this.radius, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect.deflate(strokeWidth / 2), Radius.circular(radius));
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = SweepGradient(
        colors: const [AppColors.pink, AppColors.primary, AppColors.secondary, AppColors.lime, AppColors.pink],
        transform: GradientRotation(progress * math.pi * 2),
      ).createShader(rect);

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12)
      ..shader = SweepGradient(
        colors: [
          AppColors.pink.withOpacity(.0),
          AppColors.primary.withOpacity(.55),
          AppColors.secondary.withOpacity(.60),
          AppColors.lime.withOpacity(.48),
          AppColors.pink.withOpacity(.0),
        ],
        transform: GradientRotation(progress * math.pi * 2),
      ).createShader(rect);

    canvas.drawRRect(rrect, glowPaint);
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant GlowBorderPainter oldDelegate) => oldDelegate.progress != progress;
}
