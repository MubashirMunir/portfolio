import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF05040F);
  static const Color surface = Color(0xFF0C1024);
  static const Color card = Color(0xFF10162E);
  static const Color cardLight = Color(0xFF1C2550);
  static const Color primary = Color(0xFF8B5CF6);
  static const Color secondary = Color(0xFF22D3EE);
  static const Color pink = Color(0xFFFF3DAD);
  static const Color orange = Color(0xFFFF8A3D);
  static const Color lime = Color(0xFFA3FF12);
  static const Color accent = Color(0xFFFFD166);
  static const Color success = Color(0xFF20F58A);
  static const Color danger = Color(0xFFFF4D7D);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFC8D3FF);
  static const Color textMuted = Color(0xFF8794C4);
  static const Color border = Color(0x33FFFFFF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [pink, primary, secondary],
    stops: [0, .48, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmGradient = LinearGradient(
    colors: [orange, pink, accent],
    stops: [0, .55, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient neonGradient = LinearGradient(
    colors: [lime, secondary, primary, pink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF1C1644), Color(0xFF071827), Color(0xFF120817)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Color(0x33FFFFFF), Color(0x12FFFFFF), Color(0x05FFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
