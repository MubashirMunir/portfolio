import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_strings.dart';
import '../sections/contact_section.dart';
import '../sections/hero_section.dart';
import '../sections/process_section.dart';
import '../sections/projects_section.dart';
import '../sections/services_section.dart';
import '../sections/stack_section.dart';
import '../state/portfolio_controller.dart';
import '../widgets/animated_background.dart';
import '../widgets/top_navigation.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PortfolioController>();

    return Scaffold(
      body: AnimatedBackground(
        child: Stack(
          children: [
            CustomScrollView(
              controller: controller.scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: HeroSection(key: controller.sectionKeys[AppStrings.sectionHome])),


                SliverToBoxAdapter(child: ServicesSection(key: controller.sectionKeys[AppStrings.sectionServices])),

                SliverToBoxAdapter(child: ProjectsSection(key: controller.sectionKeys[AppStrings.sectionProjects])),
                SliverToBoxAdapter(child: StackSection(key: controller.sectionKeys[AppStrings.sectionStack])),
                SliverToBoxAdapter(child: ProcessSection(key: controller.sectionKeys[AppStrings.sectionProcess])),
                SliverToBoxAdapter(child: ContactSection(key: controller.sectionKeys[AppStrings.sectionContact])),
                // const SliverToBoxAdapter(child: SizedBox(height: 42)),
              ],
            ),
            const TopNavigation(),
          ],
        ),
      ),
    );
  }
}
