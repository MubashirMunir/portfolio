import 'package:flutter/material.dart';

class ResponsiveGrid extends StatelessWidget {
  final int itemCount;
  final double spacing;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final Widget Function(BuildContext context, int index) itemBuilder;

  const ResponsiveGrid({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.spacing = 18,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1100 ? desktopColumns : width >= 700 ? tabletColumns : mobileColumns;
        final itemWidth = (width - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: List.generate(

            itemCount,
            (index) => SizedBox(width: itemWidth, child: itemBuilder(context, index)),
          ),
        );
      },
    );
  }
}
