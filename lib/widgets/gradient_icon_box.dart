import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class GradientIconBox extends StatelessWidget {
  final IconData icon;
  final bool warm;
  final double size;
  final double iconSize;

  const GradientIconBox({
    super.key,
    required this.icon,
    this.warm = false,
    this.size = 56,
    this.iconSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = warm ? AppColors.warmGradient : AppColors.primaryGradient;
    final shadowColor = warm ? AppColors.orange : AppColors.secondary;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(size * .32),
        border: Border.all(color: Colors.white.withOpacity(.28)),
        boxShadow: [
          BoxShadow(color: shadowColor.withOpacity(.44), blurRadius: 30, offset: const Offset(0, 14)),
          BoxShadow(color: AppColors.pink.withOpacity(.22), blurRadius: 42, offset: const Offset(-8, 8)),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: iconSize),
    );
  }
}
