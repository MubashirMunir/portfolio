import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/app_colors.dart';
import '../core/app_data.dart';
import '../core/app_strings.dart';
import '../widgets/chip_list.dart';
import '../widgets/glass_card.dart';
import '../widgets/responsive_builder.dart';
import '../widgets/section_container.dart';
import 'hero_section.dart';

class StackSection extends StatelessWidget {
  const StackSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionContainer(
      eyebrow: AppStrings.stackEyebrow,
      title: AppStrings.stackTitle,
      description: AppStrings.stackDescription,
      child: ResponsiveBuilder(
        mobile: Column(children: [
          SkillCloud(),
          SizedBox(height: 20),
          BuildPracticePanel(),
          Expanded(flex: 9, child: HeroVisual()),
        ]),
        desktop: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 11, child: SkillCloud()),
          SizedBox(width: 20),
          SizedBox(width: 20),
          Expanded(flex: 9, child: HeroVisual()),
        ]),
      ),
    );
  }
}

class SkillCloud extends StatelessWidget {
  const SkillCloud({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(26),
      borderRadius: BorderRadius.circular(34),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: List.generate(AppData.skills.length, (index) {
          return PortfolioChip(
                  label: AppData.skills[index], highlighted: true)
              .animate(delay: Duration(milliseconds: 30 * index))
              .fadeIn(duration: 420.ms)
              .scale(begin: const Offset(.94, .94));
        }),
      ),
    );
  }
}

class BuildPracticePanel extends StatelessWidget {
  const BuildPracticePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(26),
      borderRadius: BorderRadius.circular(34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          PanelTitle(title: AppStrings.codeStandardsTitle),
          SizedBox(height: 18),
          PracticeItem(
              icon: Icons.account_tree_rounded,
              title: AppStrings.providerArchitectureTitle,
              text: AppStrings.providerArchitectureText),
          PracticeItem(
              icon: Icons.dashboard_customize_rounded,
              title: AppStrings.reusableWidgetsTitle,
              text: AppStrings.reusableWidgetsText),
          PracticeItem(
              icon: Icons.devices_rounded,
              title: AppStrings.responsiveFirstTitle,
              text: AppStrings.responsiveFirstText),
          PracticeItem(
              icon: Icons.speed_rounded,
              title: AppStrings.performanceAwareTitle,
              text: AppStrings.performanceAwareText),
          SizedBox(height: 12),
          PracticeSummary(),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideX(begin: .08);
  }
}

class PanelTitle extends StatelessWidget {
  final String title;

  const PanelTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.w900));
  }
}

class PracticeItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const PracticeItem(
      {super.key, required this.icon, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(.10),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.border)),
            child: Icon(icon, color: AppColors.secondary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(text,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary, height: 1.55)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PracticeSummary extends StatelessWidget {
  const PracticeSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
            colors: [Color(0x1A6D5DFB), Color(0x1500E5FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        AppStrings.practiceSummary,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            height: 1.6,
            fontWeight: FontWeight.w600),
      ),
    );
  }
}
