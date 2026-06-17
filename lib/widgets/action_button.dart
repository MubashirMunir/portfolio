import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class ActionButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool outlined;
  final bool expanded;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.outlined = false,
    this.expanded = false,
  });

  @override
  State<ActionButton> createState() => ActionButtonState();
}

class ActionButtonState extends State<ActionButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final button = MouseRegion(
      onEnter: (event) => setState(() => isHovered = true),
      onExit: (event) => setState(() => isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, isHovered ? -3 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          decoration: BoxDecoration(
            gradient: widget.outlined ? null : AppColors.primaryGradient,
            color: widget.outlined ? Colors.white.withOpacity(.06) : null,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: widget.outlined ? AppColors.border : Colors.transparent),
            boxShadow: !widget.outlined
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(isHovered ? .40 : .24),
                      blurRadius: isHovered ? 28 : 18,
                      offset: const Offset(0, 12),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: widget.expanded ? MainAxisSize.max : MainAxisSize.min,
            children: [
              Icon(widget.icon, color: AppColors.textPrimary, size: 20),
              const SizedBox(width: 10),
              if (widget.expanded)
                Flexible(child: ButtonLabelText(label: widget.label))
              else
                ButtonLabelText(label: widget.label),
            ],
          ),
        ),
      ),
    );

    return widget.expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}


class ButtonLabelText extends StatelessWidget {
  final String label;

  const ButtonLabelText({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
    );
  }
}
