import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/link_launcher.dart';
import '../../data/models/social_link.dart';
import 'hover_builder.dart';
import 'magnetic.dart';

class SocialIconButton extends StatelessWidget {
  const SocialIconButton({super.key, required this.link});

  final SocialLink link;

  @override
  Widget build(BuildContext context) {
    return Magnetic(
      strength: 0.4,
      child: Tooltip(
        message: link.label,
        child: HoverBuilder(
          onTap: () => openLink(link.url),
          builder: (context, hovered) => AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: Matrix4.translationValues(0, hovered ? -4 : 0, 0),
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: hovered
                  ? AppColors.accent.withValues(alpha: 0.12)
                  : AppColors.surface,
              border: Border.all(
                color: hovered ? AppColors.accent : AppColors.border,
              ),
            ),
            child: Icon(
              link.icon,
              size: 20,
              color: hovered ? AppColors.accent : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
