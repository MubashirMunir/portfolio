import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_provider_portfolio/widgets/about_section.dart';
import 'package:provider/provider.dart';

import '../core/app_breakpoints.dart';
import '../core/app_colors.dart';
import '../core/app_data.dart';
import '../core/app_strings.dart';
import '../core/link_launcher.dart';
import '../state/portfolio_controller.dart';
import '../widgets/action_button.dart';
import '../widgets/animated_glow_border.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_icon_box.dart';
import '../widgets/gradient_text.dart';
import '../widgets/responsive_builder.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppBreakpoints.isMobile(context);

    return SizedBox(
      width: double.infinity,
      child: Center(
        child: ConstrainedBox(
          constraints:
              BoxConstraints(maxWidth: AppBreakpoints.contentWidth(context)),
          child: Padding(
            padding: EdgeInsets.only(
                top: isMobile ? 112 : 100, bottom: isMobile ? 58 : 50),
            child: ResponsiveBuilder(
              mobile: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [HeroContent(), SizedBox(height: 38), HeroVisual()],
              ),
              desktop: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Expanded(flex: 11, child: HeroContent()),
                  const SizedBox(width: 52),

                  // image section
                  AboutSection()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HeroContent extends StatelessWidget {
  const HeroContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppBreakpoints.isMobile(context);
    final controller = context.read<PortfolioController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AvailabilityBadge()
            .animate()
            .fadeIn(duration: 500.ms)
            .slideY(begin: .18),
        const SizedBox(height: 26),
        Text(
          AppData.role,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w900,
                letterSpacing: -.2,
              ),
        ).animate().fadeIn(delay: 90.ms, duration: 560.ms).slideY(begin: .16),
        const SizedBox(height: 14),
        GradientText(
          text: AppData.heroTitle,
          gradient: const LinearGradient(
            colors: [
              Colors.white,
              AppColors.lime,
              AppColors.secondary,
              AppColors.pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: isMobile ? 44 : 72,
                height: 1.02,
                fontWeight: FontWeight.w900,
                letterSpacing: isMobile ? -1.4 : -2.4,
              ),
        ).animate().fadeIn(delay: 150.ms, duration: 650.ms).slideY(begin: .13),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            AppData.heroDescription,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.75,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ).animate().fadeIn(delay: 230.ms, duration: 650.ms).slideY(begin: .12),
        const SizedBox(height: 32),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            ActionButton(
                label: AppStrings.startProjectButton,
                icon: Icons.rocket_launch_rounded,
                onTap: () =>
                    controller.scrollToSection(AppStrings.sectionContact)),
            ActionButton(
                label: AppStrings.viewWorkButton,
                icon: Icons.layers_rounded,
                onTap: () =>
                    controller.scrollToSection(AppStrings.sectionProjects),
                outlined: true),
            ActionButton(
                label: AppStrings.githubButton,
                icon: Icons.code_rounded,
                onTap: () => LinkLauncher.openUrl(AppData.github),
                outlined: true),
          ],
        ).animate().fadeIn(delay: 310.ms, duration: 650.ms).slideY(begin: .15),
        const SizedBox(height: 38),
        const StatStrip().animate().fadeIn(delay: 390.ms, duration: 700.ms),
      ],
    );
  }
}

class AvailabilityBadge extends StatelessWidget {
  const AvailabilityBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppBreakpoints.isMobile(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.06),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
        children: [
          const PulsingDot(),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              AppStrings.availabilityBadge,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.textSecondary, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class PulsingDot extends StatefulWidget {
  const PulsingDot({super.key});

  @override
  State<PulsingDot> createState() => PulsingDotState();
}

class PulsingDotState extends State<PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final scale = 1 + animationController.value * .65;
        return Stack(
          alignment: Alignment.center,
          children: [
            Transform.scale(
              scale: scale,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.success.withOpacity(.18)),
              ),
            ),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: AppColors.success),
            ),
          ],
        );
      },
    );
  }
}

class StatStrip extends StatelessWidget {
  const StatStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 14,
      children: AppData.stats
          .map((item) => StatPill(value: item.value, label: item.label))
          .toList(),
    );
  }
}

class StatPill extends StatelessWidget {
  final String value;
  final String label;

  const StatPill({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      borderRadius: BorderRadius.circular(22),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(width: 10),
          SizedBox(
            width: 98,
            child: Text(label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.35,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class HeroVisual extends StatelessWidget {
  const HeroVisual({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedGlowBorder(
      radius: 36,
      child: GlassCard(
        padding: const EdgeInsets.all(20),
        borderRadius: BorderRadius.circular(36),
        child: Column(
          children: const [
            DashboardHeader(),
            SizedBox(height: 22),
            DashboardPreview(),
            SizedBox(height: 16),
            DashboardFeatureRow(),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 260.ms, duration: 700.ms)
        .scale(begin: const Offset(.96, .96));
  }
}

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const WindowDot(color: AppColors.danger),
        const SizedBox(width: 8),
        const WindowDot(color: AppColors.accent),
        const SizedBox(width: 8),
        const WindowDot(color: AppColors.success),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.12),
              borderRadius: BorderRadius.circular(999)),
          child: Text(AppStrings.providerUiBadge,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1)),
        ),
      ],
    );
  }
}

class WindowDot extends StatelessWidget {
  final Color color;

  const WindowDot({super.key, required this.color});

  @override
  Widget build(BuildContext context) => Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color));
}

class DashboardPreview extends StatelessWidget {
  const DashboardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFF351A7A), Color(0xFF0C2C4E), Color(0xFF2B0B2D)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const GradientIconBox(
                  icon: Icons.auto_awesome_rounded, size: 54, iconSize: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.dashboardTitle,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 5),
                    Text(AppStrings.dashboardSubtitle,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.textSecondary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Row(children: [
            Expanded(
                child: MiniMetric(
                    label: AppStrings.metricUiScoreLabel,
                    value: AppStrings.metricUiScoreValue)),
            SizedBox(width: 12),
            Expanded(
                child: MiniMetric(
                    label: AppStrings.metricSpeedLabel,
                    value: AppStrings.metricSpeedValue))
          ]),
          const SizedBox(height: 16),
          const AnimatedChartBars(),
        ],
      ),
    );
  }
}

class MiniMetric extends StatelessWidget {
  final String label;
  final String value;

  const MiniMetric({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(.055),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: AppColors.textMuted)),
        const SizedBox(height: 8),
        Text(value,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w900)),
      ]),
    );
  }
}

class AnimatedChartBars extends StatelessWidget {
  const AnimatedChartBars({super.key});

  @override
  Widget build(BuildContext context) {
    const values = [.34, .48, .42, .70, .58, .82, .76, .92];

    return SizedBox(
      height: 126,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(values.length, (index) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: .08, end: values[index]),
                duration: Duration(milliseconds: 800 + index * 90),
                curve: Curves.easeOutCubic,
                builder: (context, height, child) {
                  return FractionallySizedBox(
                    heightFactor: height,
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      decoration: BoxDecoration(
                          gradient: index.isEven
                              ? AppColors.primaryGradient
                              : AppColors.warmGradient,
                          borderRadius: BorderRadius.circular(999)),
                    ),
                  );
                },
              ),
            ),
          );
        }),
      ),
    );
  }
}

class DashboardFeatureRow extends StatelessWidget {
  const DashboardFeatureRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
            child: DashboardFeatureTile(
                icon: Icons.security_rounded, title: AppStrings.featureRoles)),
        SizedBox(width: 12),
        Expanded(
            child: DashboardFeatureTile(
                icon: Icons.analytics_rounded,
                title: AppStrings.featureReports)),
        SizedBox(width: 12),
        Expanded(
            child: DashboardFeatureTile(
                icon: Icons.payments_rounded,
                title: AppStrings.featureBilling)),
      ],
    );
  }
}

class DashboardFeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const DashboardFeatureTile(
      {super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(.055),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border)),
      child: Column(
        children: [
          Icon(icon, color: AppColors.secondary, size: 22),
          const SizedBox(height: 8),
          Text(title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}
