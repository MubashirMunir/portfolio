import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'glass_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return  GlassCard(
      hasShadow: true,
      padding: const EdgeInsets.all(28),
      borderRadius: BorderRadius.circular(36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(.25),
                  blurRadius: 30,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 120,
              backgroundColor: AppColors.surface,
              backgroundImage: AssetImage("assets/images/me1.jpg"),
            ),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.10),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: AppColors.primary.withOpacity(.18),
              ),
            ),
            child: Text(
              "Software Engineer",
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            "About Me",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w900,
              letterSpacing: -.6,
            ),
          ),

          const SizedBox(height: 15),

          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Text(
              "Im Flutter Developer specializing in Flutter mobile, web applications, dashboards, CRM systems. I focus on building responsive, scalable, and high-performance solutions with clean architecture and modern user experiences.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                height: 1.8,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 30),


        ],
      ),
    );
  }
}
