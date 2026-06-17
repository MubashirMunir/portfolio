import 'package:flutter/material.dart';

import '../core/app_breakpoints.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final type = AppBreakpoints.screenType(context);
    if (type == DeviceScreenType.desktop) return desktop;
    if (type == DeviceScreenType.tablet) return tablet ?? desktop;
    return mobile;
  }
}
