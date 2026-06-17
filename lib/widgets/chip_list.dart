import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class ChipList extends StatelessWidget {
  final List<String> items;
  final bool highlighted;

  const ChipList({super.key, required this.items, this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) => PortfolioChip(label: item, highlighted: highlighted)).toList(),
    );
  }
}

class PortfolioChip extends StatelessWidget {
  final String label;
  final bool highlighted;

  const PortfolioChip({super.key, required this.label, this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: highlighted ? 16 : 11, vertical: highlighted ? 10 : 7),
      decoration: BoxDecoration(
        gradient: highlighted ? AppColors.primaryGradient : null,
        color: highlighted ? null : Colors.white.withOpacity(.06),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: highlighted ? Colors.transparent : AppColors.border),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
      ),
    );
  }
}
