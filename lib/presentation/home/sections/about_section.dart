import 'package:flutter/material.dart';

import '../../../core/layout/breakpoints.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/stat.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/portfolio_section.dart';
import '../../widgets/animated_counter.dart';
import '../../widgets/gradient_text.dart';
import '../../widgets/hover_card.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final bio = Reveal(
      child: Text(
        PortfolioData.about,
        style: AppText.body(size: mobile ? 16 : 18),
      ),
    );
    final stats = Column(
      children: [
        for (final (index, stat) in PortfolioData.stats.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Reveal(
              delay: Duration(milliseconds: 150 * index),
              offset: const Offset(0.15, 0),
              child: _StatCard(stat: stat),
            ),
          ),
      ],
    );

    return SectionContainer(
      section: PortfolioSection.about,
      child: mobile
          ? Column(children: [bio, const SizedBox(height: 40), stats])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: bio),
                const SizedBox(width: 60),
                Expanded(flex: 2, child: stats),
              ],
            ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});

  final Stat stat;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 22),
      child: Row(
        children: [
          SizedBox(
            width: 130,
            child: GradientText.builder(
              child: AnimatedCounter(
                value: stat.value,
                style: AppText.heading(40),
              ),
            ),
          ),
          Expanded(child: Text(stat.label, style: AppText.body())),
        ],
      ),
    );
  }
}
