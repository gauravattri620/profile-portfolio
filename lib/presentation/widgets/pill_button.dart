import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'hover_builder.dart';
import 'magnetic.dart';

enum PillButtonVariant { filled, outlined }

class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = PillButtonVariant.filled,
    this.compact = false,
  });

  const PillButton.outlined({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.compact = false,
  }) : variant = PillButtonVariant.outlined;

  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final PillButtonVariant variant;
  final bool compact;

  bool get _isFilled => variant == PillButtonVariant.filled;

  @override
  Widget build(BuildContext context) {
    return Magnetic(
      child: HoverBuilder(
        onTap: onPressed,
        builder: (context, hovered) => AnimatedScale(
          scale: hovered ? 1.05 : 1,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 18 : 26,
              vertical: compact ? 10 : 16,
            ),
            decoration: _decoration(hovered),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: _foreground),
                  const SizedBox(width: 10),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: _foreground,
                    fontWeight: FontWeight.w600,
                    fontSize: compact ? 14 : 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color get _foreground =>
      _isFilled ? AppColors.onAccent : AppColors.textPrimary;

  BoxDecoration _decoration(bool hovered) {
    final radius = BorderRadius.circular(50);
    if (_isFilled) {
      return BoxDecoration(
        color: hovered ? AppColors.accentLight : AppColors.accent,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: hovered ? 0.5 : 0.25),
            blurRadius: hovered ? 30 : 18,
            offset: const Offset(0, 8),
          ),
        ],
      );
    }
    return BoxDecoration(
      color: hovered
          ? AppColors.accent.withValues(alpha: 0.1)
          : Colors.transparent,
      borderRadius: radius,
      border: Border.all(
        color: hovered ? AppColors.accent : AppColors.border,
        width: 1.5,
      ),
    );
  }
}
