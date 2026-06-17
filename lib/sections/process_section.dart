import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/app_colors.dart';
import '../core/app_data.dart';
import '../core/app_strings.dart';
import '../models/process_step_item.dart';
import '../widgets/glass_card.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_container.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      eyebrow: AppStrings.processEyebrow,
      title: AppStrings.processTitle,
      description: AppStrings.processDescription,
      child: Column(
        children: [
          ResponsiveGrid(
            itemCount: AppData.processSteps.length,
            desktopColumns: 4,
            itemBuilder: (context, index) {
              return ProcessStepCard(step: AppData.processSteps[index], index: index)
                  .animate(delay: Duration(milliseconds: index * 120))
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: .12);
            },
          ),
          const SizedBox(height: 30),
          const TestimonialsGrid(),
        ],
      ),
    );
  }
}

class ProcessStepCard extends StatelessWidget {
  final ProcessStepItem step;
  final int index;

  const ProcessStepCard({super.key, required this.step, required this.index});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(22),
      borderRadius: BorderRadius.circular(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(gradient: index.isEven ? AppColors.primaryGradient : AppColors.warmGradient, borderRadius: BorderRadius.circular(16)),
            child: Text(step.number, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900, color: Colors.white)),
          ),
          const SizedBox(height: 22),
          Text(step.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, height: 1.15)),
          const SizedBox(height: 12),
          Text(step.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.65)),
        ],
      ),
    );
  }
}

class TestimonialsGrid extends StatelessWidget {
  const TestimonialsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGrid(
      itemCount: AppData.testimonials.length,
      desktopColumns: 2,
      tabletColumns: 2,
      itemBuilder: (context, index) {
        final testimonial = AppData.testimonials[index];
        return GlassCard(
          padding: const EdgeInsets.all(24),
          borderRadius: BorderRadius.circular(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.format_quote_rounded, color: AppColors.secondary, size: 34),
              const SizedBox(height: 12),
              Text(testimonial.quote, style: Theme.of(context).textTheme.titleMedium?.copyWith(height: 1.55, fontWeight: FontWeight.w700)),
              const SizedBox(height: 22),
              Text(testimonial.name, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              Text(testimonial.role, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textMuted)),
            ],
          ),
        );
      },
    ).animate().fadeIn(duration: 600.ms).slideY(begin: .08);
  }
}
