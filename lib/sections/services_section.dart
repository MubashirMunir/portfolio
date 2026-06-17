import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/app_colors.dart';
import '../core/app_strings.dart';
import '../core/app_data.dart';
import '../models/service_item.dart';
import '../widgets/chip_list.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_icon_box.dart';
import '../widgets/hover_lift.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_container.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      eyebrow: AppStrings.servicesEyebrow,
      title: AppStrings.servicesTitle,
      description: AppStrings.servicesDescription,
      child: ResponsiveGrid(
        itemCount: AppData.services.length,
        desktopColumns: 4,
        itemBuilder: (context, index) {
          final service = AppData.services[index];
          return ServiceCard(service: service, index: index)
              .animate(delay: Duration(milliseconds: 90 * index))
              .fadeIn(duration: 550.ms)
              .slideY(begin: .15);
        },
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final ServiceItem service;
  final int index;

  const ServiceCard({super.key, required this.service, required this.index});

  @override
  Widget build(BuildContext context) {
    return HoverLift(
      child: GlassCard(
        padding: const EdgeInsets.all(24),
        borderRadius: BorderRadius.circular(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GradientIconBox(icon: service.icon, warm: index.isOdd),
            const SizedBox(height: 22),
            Text(service.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, height: 1.15)),
            const SizedBox(height: 14),
            Text(
              service.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.65, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            ChipList(items: service.highlights),
          ],
        ),
      ),
    );
  }
}
