import 'package:flutter/material.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../navigation/portfolio_section.dart';
import 'reveal.dart';

class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.section,
    required this.child,
  });

  final PortfolioSection section;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    return ContentWidth(
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 20 : 40,
        vertical: mobile ? 64 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: _Heading(
              number: section.index,
              title: section.label,
              mobile: mobile,
            ),
          ),
          SizedBox(height: mobile ? 36 : 56),
          child,
        ],
      ),
    );
  }
}

class ContentWidth extends StatelessWidget {
  const ContentWidth({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: Breakpoints.maxContentWidth,
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({
    required this.number,
    required this.title,
    required this.mobile,
  });

  final int number;
  final String title;
  final bool mobile;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(number.toString().padLeft(2, '0'), style: AppText.label(size: 18)),
        const SizedBox(width: 12),
        Text(title, style: AppText.heading(mobile ? 28 : 38)),
        const SizedBox(width: 20),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.border,
                  AppColors.border.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
