import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/app_breakpoints.dart';
import '../core/app_colors.dart';

class SectionContainer extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String description;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const SectionContainer({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final verticalPadding = AppBreakpoints.isMobile(context) ? 58.0 : 40.0;

    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.symmetric(vertical: verticalPadding),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppBreakpoints.contentWidth(context)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(eyebrow: eyebrow, title: title, description: description),
              SizedBox(height: AppBreakpoints.isMobile(context) ? 30 : 46),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String description;

  const SectionHeader({super.key, required this.eyebrow, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppBreakpoints.isMobile(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 800),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.10),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              eyebrow.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.secondary,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w900,
                  ),
            ),
          ),
          const SizedBox(height: 66),
          Text(
            title,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: isMobile ? 32 : 46,
                  height: 1.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.2,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.7,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 550.ms).slideY(begin: .10);
  }
}
