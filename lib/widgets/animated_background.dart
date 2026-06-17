import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class AnimatedBackground extends StatefulWidget {
  final Widget child;

  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => AnimatedBackgroundState();
}

class AnimatedBackgroundState extends State<AnimatedBackground> with SingleTickerProviderStateMixin {
  late final AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(vsync: this, duration: const Duration(seconds: 24))..repeat();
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
      builder: (context, child) {
        return CustomPaint(
          painter: BackgroundPainter(progress: animationController.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class BackgroundPainter extends CustomPainter {
  final double progress;

  BackgroundPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final basePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF05040F), Color(0xFF0B1029), Color(0xFF16061E), Color(0xFF040712)],
        stops: [0, .38, .72, 1],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(rect);

    canvas.drawRect(rect, basePaint);
    drawAurora(canvas, size);
    drawLightBeams(canvas, size);
    drawParticles(canvas, size);
    drawGrid(canvas, size);
  }

  void drawAurora(Canvas canvas, Size size) {
    drawOrb(canvas, Offset(size.width * (.16 + .05 * math.sin(progress * math.pi * 2)), size.height * (.16 + .03 * math.cos(progress * math.pi * 2))), size.width * .30, AppColors.pink.withOpacity(.33));
    drawOrb(canvas, Offset(size.width * (.82 + .04 * math.cos(progress * math.pi * 2)), size.height * (.22 + .04 * math.sin(progress * math.pi * 2))), size.width * .27, AppColors.secondary.withOpacity(.26));
    drawOrb(canvas, Offset(size.width * (.60 + .05 * math.sin(progress * math.pi * 3)), size.height * (.73 + .035 * math.cos(progress * math.pi * 3))), size.width * .34, AppColors.primary.withOpacity(.24));
    drawOrb(canvas, Offset(size.width * (.30 + .04 * math.cos(progress * math.pi * 4)), size.height * .88), size.width * .22, AppColors.lime.withOpacity(.12));
  }

  void drawOrb(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..shader = RadialGradient(colors: [color, color.withOpacity(0)]).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  void drawLightBeams(Canvas canvas, Size size) {
    final beamPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.2
      ..shader = LinearGradient(
        colors: [AppColors.secondary.withOpacity(0), AppColors.secondary.withOpacity(.18), AppColors.pink.withOpacity(0)],
      ).createShader(Offset.zero & size);

    for (int i = 0; i < 6; i++) {
      final offset = (progress * size.width * .42 + i * size.width * .22) % (size.width * 1.3) - size.width * .15;
      canvas.drawLine(Offset(offset, -20), Offset(offset + size.width * .38, size.height + 20), beamPaint);
    }
  }

  void drawParticles(Canvas canvas, Size size) {
    for (int i = 0; i < 72; i++) {
      final seed = i * 19.73;
      final x = (size.width * ((math.sin(seed) + 1) / 2) + progress * (18 + i % 7)) % size.width;
      final y = (size.height * ((math.cos(seed * 1.31) + 1) / 2) + progress * (26 + i % 5)) % size.height;
      final pulse = .45 + .55 * math.sin(progress * math.pi * 2 + i);
      final color = i % 3 == 0 ? AppColors.secondary : i % 3 == 1 ? AppColors.pink : AppColors.lime;
      final paint = Paint()..color = color.withOpacity(.08 + pulse * .16);
      canvas.drawCircle(Offset(x, y), 1.2 + (i % 4) * .35, paint);
    }
  }

  void drawGrid(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(.028)
      ..strokeWidth = 1;

    const gap = 58.0;
    for (double x = (progress * gap) % gap; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant BackgroundPainter oldDelegate) => oldDelegate.progress != progress;
}
