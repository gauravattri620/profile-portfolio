import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/link_launcher.dart';
import 'hover_builder.dart';

class UnderlineLink extends StatelessWidget {
  const UnderlineLink({
    super.key,
    required this.text,
    required this.url,
    required this.style,
  });

  final String text;
  final String url;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: () => openLink(url),
      builder: (context, hovered) => Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: style.copyWith(
              color: hovered ? AppColors.textPrimary : style.color,
            ),
            child: Text(text),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: -3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: AnimatedFractionallySizedBox(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                widthFactor: hovered ? 1 : 0,
                child: Container(
                  height: 1.5,
                  decoration: const BoxDecoration(gradient: AppColors.gradient),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
