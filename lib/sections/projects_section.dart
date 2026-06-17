import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/app_colors.dart';
import '../core/app_data.dart';
import '../core/app_strings.dart';
import '../core/link_launcher.dart';
import '../models/project_item.dart';
import '../widgets/action_button.dart';
import '../widgets/chip_list.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_icon_box.dart';
import '../widgets/hover_lift.dart';
import '../widgets/responsive_grid.dart';
import '../widgets/section_container.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      eyebrow: AppStrings.projectsEyebrow,
      title: AppStrings.projectsTitle,
      description: AppStrings.projectsDescription,
      child: Column(
        children: [
          ResponsiveGrid(
            itemCount: AppData.projects.length,
            desktopColumns: 3,
            itemBuilder: (context, index) {
              final project = AppData.projects[index];
              return ProjectCard(project: project, index: index)
                  .animate(delay: Duration(milliseconds: 110 * index))
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: .14);
            },
          ),
          const SizedBox(height: 32),
          const CaseStudyBanner().animate().fadeIn(duration: 650.ms).slideY(begin: .10),
        ],
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final ProjectItem project;
  final int index;

  const ProjectCard({super.key, required this.project, required this.index});

  @override
  Widget build(BuildContext context) {
    return HoverLift(
      child: GlassCard(
        padding: const EdgeInsets.all(24),
        borderRadius: BorderRadius.circular(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProjectPreview(project: project, index: index),
            const SizedBox(height: 22),
            Text(project.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900, height: 1.15)),
            const SizedBox(height: 12),
            Text(project.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.65, fontWeight: FontWeight.w500)),
            const SizedBox(height: 20),
            ChipList(items: project.tags),
          ],
        ),
      ),
    );
  }
}

class ProjectPreview extends StatelessWidget {
  final ProjectItem project;
  final int index;

  const ProjectPreview({super.key, required this.project, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(colors: previewColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          Positioned(right: -22, top: -22, child: Icon(project.icon, size: 140, color: Colors.white.withOpacity(.08))),
          Positioned(left: 18, top: 18, child: CategoryBadge(label: project.category)),
          Positioned(left: 20, bottom: 20, child: GradientIconBox(icon: project.icon, warm: index.isOdd, size: 64, iconSize: 32)),
        ],
      ),
    );
  }

  List<Color> get previewColors {
    if (index == 1) return const [Color(0xFF082D44), Color(0xFF5825D8), Color(0xFFFF3DAD)];
    if (index == 2) return const [Color(0xFF4A1B00), Color(0xFFFF8A3D), Color(0xFF651FFF)];
    return const [Color(0xFF2D0B70), Color(0xFF087EA4), Color(0xFF1CFFB0)];
  }
}

class CategoryBadge extends StatelessWidget {
  final String label;

  const CategoryBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(.10), borderRadius: BorderRadius.circular(999), border: Border.all(color: AppColors.border)),
      child: Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w900)),
    );
  }
}

class CaseStudyBanner extends StatelessWidget {
  const CaseStudyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 820;
    final content = CaseStudyContent(onTap: () => LinkLauncher.openEmail(AppData.email, subject: AppStrings.caseStudyEmailSubject));

    return GlassCard(
      padding: const EdgeInsets.all(26),
      borderRadius: BorderRadius.circular(34),
      child: isNarrow ? content : Row(children: [Expanded(child: content), const SizedBox(width: 24), ActionButton(label: AppStrings.requestCaseStudyButton, icon: Icons.mail_rounded, onTap: () => LinkLauncher.openEmail(AppData.email, subject: AppStrings.caseStudyEmailSubject))]),
    );
  }
}

class CaseStudyContent extends StatelessWidget {
  final VoidCallback onTap;

  const CaseStudyContent({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 820;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.caseStudyTitle, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        Text(AppStrings.caseStudyDescription, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary, height: 1.55)),
        if (isNarrow) ...[
          const SizedBox(height: 20),
          ActionButton(label: AppStrings.requestCaseStudyButton, icon: Icons.mail_rounded, onTap: onTap, expanded: true),
        ],
      ],
    );
  }
}
