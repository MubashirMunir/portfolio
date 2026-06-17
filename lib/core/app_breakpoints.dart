import 'package:flutter/material.dart';

enum DeviceScreenType { mobile, tablet, desktop }

class AppBreakpoints {
  static const double mobile = 700;
  static const double desktop = 1100;
  static const double maxWidth = 1180;

  static DeviceScreenType screenType(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobile) return DeviceScreenType.mobile;
    if (width < desktop) return DeviceScreenType.tablet;
    return DeviceScreenType.desktop;
  }

  static bool isMobile(BuildContext context) => screenType(context) == DeviceScreenType.mobile;
  static bool isTablet(BuildContext context) => screenType(context) == DeviceScreenType.tablet;
  static bool isDesktop(BuildContext context) => screenType(context) == DeviceScreenType.desktop;

  static double contentWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 1320) return maxWidth;
    if (width >= 900) return width - 96;
    return width - 40;
  }

  static EdgeInsets pagePadding(BuildContext context) {
    if (isMobile(context)) return const EdgeInsets.symmetric(horizontal: 20);
    if (isTablet(context)) return const EdgeInsets.symmetric(horizontal: 48);
    return const EdgeInsets.symmetric(horizontal: 64);
  }
}
