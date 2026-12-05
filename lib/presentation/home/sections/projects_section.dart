import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/project.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/portfolio_section.dart';
import '../../widgets/hover_card.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';
import '../../widgets/store_button.dart';
import '../../widgets/tilt.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const _gap = 24.0;

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      section: PortfolioSection.projects,
      child: LayoutBuilder(
        builder: (context, constraints) {
          const projects = PortfolioData.projects;

          if (constraints.maxWidth <= 760) {
            return Column(
              children: [
                for (final (index, project) in projects.indexed) ...[
                  if (index > 0) const SizedBox(height: _gap),
                  _animatedCard(project, fillHeight: false),
                ],
              ],
            );
          }

          const columns = 2;
          final rows = [
            for (var start = 0; start < projects.length; start += columns)
              projects.skip(start).take(columns).toList(),
          ];

          return Column(
            children: [
              for (final (rowIndex, row) in rows.indexed) ...[
                if (rowIndex > 0) const SizedBox(height: _gap),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < columns; i++) ...[
                        if (i > 0) const SizedBox(width: _gap),
                        Expanded(
                          child: i < row.length
                              ? _animatedCard(
                                  row[i],
                                  fillHeight: true,
                                  delay: Duration(milliseconds: 120 * i),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _animatedCard(
    Project project, {
    required bool fillHeight,
    Duration delay = Duration.zero,
  }) {
    return Reveal(
      delay: delay,
      child: Tilt(
        maxAngle: 0.06,
        child: _ProjectCard(project: project, fillHeight: fillHeight),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.fillHeight});

  final Project project;
  final bool fillHeight;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      lift: 0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(project: project),
          const SizedBox(height: 20),
          Text(project.description, style: AppText.body(size: 15)),
          const SizedBox(height: 16),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'My role  ', style: AppText.label(size: 13)),
                TextSpan(text: project.role),
              ],
            ),
            style: AppText.body(size: 14, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final tag in project.tags) _Tag(tag)],
          ),
          if (fillHeight) const Spacer(),
          if (project.links.isNotEmpty) ...[
            const SizedBox(height: 24),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final link in project.links) StoreButton(link: link),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            project.icon,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const ColoredBox(
              color: AppColors.surfaceRaised,
              child: Icon(Icons.apps_rounded, color: AppColors.accent),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(project.title, style: AppText.heading(20)),
              const SizedBox(height: 4),
              Text(
                '${project.year} · ${project.platform}',
                style: AppText.label(size: 13, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(label, style: AppText.label(size: 12)),
    );
  }
}
