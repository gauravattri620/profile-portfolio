import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'hover_builder.dart';

class HoverCard extends StatelessWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(28),
    this.lift = 8,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final double lift;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) => AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, hovered ? -lift : 0, 0),
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: hovered
                ? AppColors.accent.withValues(alpha: 0.6)
                : AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: hovered
                  ? AppColors.accent.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.2),
              blurRadius: hovered ? 40 : 20,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
