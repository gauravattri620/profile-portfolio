import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/models/project.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/portfolio_section.dart';
import '../../widgets/hover_card.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';
import '../../widgets/tilt.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const _gap = 24.0;

  int _columnsFor(double width) => switch (width) {
    > 900 => 3,
    > 560 => 2,
    _ => 1,
  };

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      section: PortfolioSection.projects,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = _columnsFor(constraints.maxWidth);
          final cardWidth =
              (constraints.maxWidth - _gap * (columns - 1)) / columns;
          return Wrap(
            spacing: _gap,
            runSpacing: _gap,
            children: [
              for (final (index, project) in PortfolioData.projects.indexed)
                Reveal(
                  delay: Duration(milliseconds: 120 * (index % columns)),
                  child: SizedBox(
                    width: cardWidth,
                    child: Tilt(child: _ProjectCard(project: project)),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final link = project.link;
    return HoverCard(
      lift: 0,
      onTap: link == null ? null : () => openLink(link),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 250),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.folder_open_rounded,
                  color: AppColors.accent,
                  size: 36,
                ),
                const Spacer(),
                if (link != null)
                  const Icon(
                    Icons.open_in_new_rounded,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text(project.title, style: AppText.heading(22)),
            const SizedBox(height: 12),
            Text(project.description, style: AppText.body(size: 15)),
            const SizedBox(height: 24),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              children: [
                for (final tag in project.tags)
                  Text(
                    tag,
                    style: AppText.label(
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
