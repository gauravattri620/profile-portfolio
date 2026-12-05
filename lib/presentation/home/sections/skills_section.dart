import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/portfolio_section.dart';
import '../../widgets/hover_builder.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      section: PortfolioSection.skills,
      child: Wrap(
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final (index, skill) in PortfolioData.skills.indexed)
            Reveal(
              delay: Duration(milliseconds: 45 * index),
              offset: const Offset(0, 0.5),
              child: _SkillChip(label: skill),
            ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      builder: (context, hovered) => AnimatedScale(
        scale: hovered ? 1.08 : 1,
        duration: const Duration(milliseconds: 200),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            gradient: hovered ? AppColors.gradient : null,
            color: hovered ? null : AppColors.border,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surfaceRaised,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.gradient,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: hovered
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
