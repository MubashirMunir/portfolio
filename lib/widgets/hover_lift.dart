import 'package:flutter/material.dart';

class HoverLift extends StatefulWidget {
  final Widget child;
  final double lift;
  final Duration duration;

  const HoverLift({
    super.key,
    required this.child,
    this.lift = 8,
    this.duration = const Duration(milliseconds: 260),
  });

  @override
  State<HoverLift> createState() => HoverLiftState();
}

class HoverLiftState extends State<HoverLift> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => setState(() => isHovered = true),
      onExit: (event) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, isHovered ? -widget.lift : 0, 0),
        child: widget.child,
      ),
    );
  }
}
