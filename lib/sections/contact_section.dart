import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../core/app_breakpoints.dart';
import '../core/app_colors.dart';
import '../core/app_data.dart';
import '../core/link_launcher.dart';
import '../widgets/action_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/responsive_builder.dart';
import '../widgets/section_container.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      eyebrow: 'Contact',
      title: 'Let’s build your Flutter app or SaaS MVP.',
      description:
          'Send your idea, features, timeline, and users. I can help you convert it into a responsive product with clean Provider-based architecture.',
      child: Column(
        children: const [
          ResponsiveBuilder(
            mobile: Column(children: [
              ContactCard(),
              SizedBox(height: 20),
              AvailabilityCard()
            ]),
            desktop:
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 10, child: ContactCard()),
              SizedBox(width: 24),
              Expanded(flex: 7, child: AvailabilityCard())
            ]),
          ),
          SizedBox(height: 42),
          PortfolioFooter(),
        ],
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  const ContactCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(30),
      borderRadius: BorderRadius.circular(36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, gradient: AppColors.primaryGradient),
              child: const Icon(Icons.handshake_rounded,
                  color: Colors.white, size: 34)),
          const SizedBox(height: 24),
          Text('Ready to turn an idea into a polished product?',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w900, height: 1.12)),
          const SizedBox(height: 14),
          Text(
              'I’m best for founders and businesses who need Flutter Web dashboards, Flutter mobile apps, SaaS MVPs, CRM / ERP interfaces, and API-connected products.',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: AppColors.textSecondary, height: 1.7)),
          const SizedBox(height: 26),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              ActionButton(
                  label: 'Email Me',
                  icon: Icons.mail_rounded,
                  onTap: () => LinkLauncher.openEmail(AppData.email)),
              ActionButton(
                  label: 'Book Call',
                  icon: Icons.calendar_month_rounded,
                  onTap: () => LinkLauncher.openUrl(AppData.calendly),
                  outlined: true),
              ActionButton(
                  label: 'LinkedIn',
                  icon: Icons.work_rounded,
                  onTap: () => LinkLauncher.openUrl(AppData.linkedin),
                  outlined: true),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 650.ms).slideY(begin: .12);
  }
}

class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(26),
      borderRadius: BorderRadius.circular(36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          AvailabilityTitle(),
          SizedBox(height: 18),
          ContactInfoRow(
              icon: Icons.location_on_rounded,
              label: 'Location',
              value: AppData.location),
          ContactInfoRow(
              icon: Icons.email_rounded, label: 'Email', value: AppData.email),
          ContactInfoRow(
              icon: Icons.phone_rounded, label: 'Phone', value: AppData.phone),
          SizedBox(height: 18),
          AvailabilityStatus(),
        ],
      ),
    ).animate(delay: 120.ms).fadeIn(duration: 650.ms).slideY(begin: .12);
  }
}

class AvailabilityTitle extends StatelessWidget {
  const AvailabilityTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('Availability',
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.w900));
  }
}

class ContactInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ContactInfoRow(
      {super.key,
      required this.icon,
      required this.label,
      required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(.06),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.border)),
            child: Icon(icon, color: AppColors.secondary, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(value,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AvailabilityStatus extends StatelessWidget {
  const AvailabilityStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
          color: AppColors.success.withOpacity(.08)),
      child: Row(
        children: [
          Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: AppColors.success)),
          const SizedBox(width: 12),
          Expanded(
              child: Text(
                  'Open for Flutter Web, SaaS MVPs, dashboards, and long-term product work.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary, height: 1.55))),
        ],
      ),
    );
  }
}

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = AppBreakpoints.isMobile(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border))),
      child: isMobile
          ? Column(children: const [
              FooterBrand(),
              SizedBox(height: 16),
              FooterLinks()
            ])
          : Row(children: const [FooterBrand(), Spacer(), FooterLinks()]),
    );
  }
}

class FooterBrand extends StatelessWidget {
  const FooterBrand({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
                shape: BoxShape.circle, gradient: AppColors.primaryGradient),
            child: const Center(
                child:
                    Text('M', style: TextStyle(fontWeight: FontWeight.w900)))),
        const SizedBox(width: 12),
        Flexible(
            child: Text(
                '© 2026 ${AppData.name}. Built with Flutter Web + Provider.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600))),
      ],
    );
  }
}

class FooterLinks extends StatelessWidget {
  const FooterLinks({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: [
        IconButton(
            onPressed: () => LinkLauncher.openUrl(AppData.github),
            icon: const Icon(Icons.code_rounded),
            tooltip: 'GitHub'),
        IconButton(
            onPressed: () => LinkLauncher.openUrl(AppData.linkedin),
            icon: const Icon(Icons.work_rounded),
            tooltip: 'LinkedIn'),
        IconButton(
            onPressed: () => LinkLauncher.openEmail(AppData.email),
            icon: const Icon(Icons.mail_rounded),
            tooltip: 'Email'),
      ],
    );
  }
}
