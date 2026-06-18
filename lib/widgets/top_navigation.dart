import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_breakpoints.dart';
import '../core/app_colors.dart';
import '../core/app_data.dart';
import '../core/app_strings.dart';
import '../state/portfolio_controller.dart';
import 'glass_card.dart';

class TopNavigation extends StatelessWidget {
  const TopNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PortfolioController>();
    final isMobile = AppBreakpoints.isMobile(context);

    return Positioned(
      top: 18,
      left: 0,
      right: 0,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppBreakpoints.contentWidth(context)),
          child: GlassCard(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 14 : 18, vertical: 12),
            borderRadius: BorderRadius.circular(999),
            hasShadow: false,
            child: Row(
              children: [
                BrandLogo(onTap: () => controller.scrollToSection(AppStrings.sectionHome)),
                const Spacer(),
                if (isMobile)
                  MobileNavigationMenu(controller: controller)
                else
                  DesktopNavigationItems(controller: controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BrandLogo extends StatelessWidget {
  final VoidCallback onTap;

  const BrandLogo({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final showText = !AppBreakpoints.isMobile(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.primaryGradient),
              child: const Center(child: Text(AppStrings.logoLetter, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900))),
            ),
            if (showText) ...[
              const SizedBox(width: 12),
              Text(
                AppData.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: -.3),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class DesktopNavigationItems extends StatelessWidget {
  final PortfolioController controller;

  const DesktopNavigationItems({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: AppData.navigationItems.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: NavigationButton(
            label: item.title,
            isSelected: item.sectionKey == controller.selectedSectionKey,
            onTap: () => controller.scrollToSection(item.sectionKey),
          ),
        );
      }).toList(),
    );
  }
}

class MobileNavigationMenu extends StatelessWidget {
  final PortfolioController controller;

  const MobileNavigationMenu({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
      color: AppColors.card,
      elevation: 14,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      onSelected: controller.scrollToSection,
      itemBuilder: (context) => AppData.navigationItems.map((item) {
        return PopupMenuItem<String>(value: item.sectionKey, child: Text(item.title));
      }).toList(),
    );
  }
}

class NavigationButton extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavigationButton({super.key, required this.label, required this.isSelected, required this.onTap});

  @override
  State<NavigationButton> createState() => NavigationButtonState();
}

class NavigationButtonState extends State<NavigationButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isActive = widget.isSelected || isHovered;

    return MouseRegion(
      onEnter: (event) => setState(() => isHovered = true),
      onExit: (event) => setState(() => isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? Colors.white.withOpacity(.10) : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            widget.label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ),
      ),
    );
  }
}
