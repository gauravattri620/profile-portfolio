import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/experience.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/portfolio_section.dart';
import '../../widgets/hover_card.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = PortfolioData.experience;
    return SectionContainer(
      section: PortfolioSection.experience,
      child: Column(
        children: [
          for (final (index, item) in items.indexed)
            Reveal(
              offset: const Offset(-0.05, 0),
              delay: Duration(milliseconds: 100 * index),
              child: _TimelineEntry(
                experience: item,
                isLast: index == items.length - 1,
              ),
            ),
        ],
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({required this.experience, required this.isLast});

  final Experience experience;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 20,
            child: Column(
              children: [
                const SizedBox(height: 30),
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.gradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.5),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 2, color: AppColors.border)),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 32),
              child: HoverCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(experience.period, style: AppText.label(size: 13)),
                    const SizedBox(height: 10),
                    Text(experience.role, style: AppText.heading(22)),
                    const SizedBox(height: 4),
                    Text(
                      experience.company,
                      style: const TextStyle(
                        color: AppColors.accentLight,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(experience.summary, style: AppText.body(size: 15)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
