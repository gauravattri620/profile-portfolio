import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/layout/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/portfolio_data.dart';
import '../navigation/navigation_cubit.dart';
import '../navigation/navigation_state.dart';
import '../navigation/portfolio_section.dart';
import 'gradient_text.dart';
import 'hover_builder.dart';
import 'pill_button.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.onResumePressed});

  final VoidCallback onResumePressed;

  @override
  Widget build(BuildContext context) {
    final isScrolled = context.select(
      (NavigationCubit c) => c.state.isScrolled,
    );
    final mobile = context.isMobile;
    final safeArea = MediaQuery.paddingOf(context);
    final horizontal = mobile ? 20.0 : 40.0;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: isScrolled ? 14 : 0,
          sigmaY: isScrolled ? 14 : 0,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: Breakpoints.navBarHeight + safeArea.top,
          decoration: BoxDecoration(
            color: isScrolled
                ? AppColors.background.withValues(alpha: 0.7)
                : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: isScrolled ? AppColors.border : Colors.transparent,
              ),
            ),
          ),
          padding: EdgeInsets.fromLTRB(
            horizontal + safeArea.left,
            safeArea.top,
            horizontal + safeArea.right,
            0,
          ),
          child: Row(
            children: [
              _Logo(onTap: () => context.read<NavigationCubit>().backToTop()),
              const Spacer(),
              if (mobile)
                IconButton(
                  icon: const Icon(
                    Icons.menu_rounded,
                    color: AppColors.textPrimary,
                  ),
                  onPressed: () => Scaffold.of(context).openEndDrawer(),
                )
              else ...[
                for (final section in PortfolioSection.navItems)
                  _NavLink(section: section),
                const SizedBox(width: 16),
                PillButton.outlined(
                  label: 'Resume',
                  icon: Icons.download_rounded,
                  compact: true,
                  onPressed: onResumePressed,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) => AnimatedRotation(
        turns: hovered ? 0.03 : 0,
        duration: const Duration(milliseconds: 250),
        child: GradientText(
          '<${PortfolioData.initials} />',
          style: AppText.heading(22),
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.section});

  final PortfolioSection section;

  @override
  Widget build(BuildContext context) {
    final isActive = context.select(
      (NavigationCubit c) => c.state.activeSection == section,
    );

    return HoverBuilder(
      onTap: () => context.read<NavigationCubit>().goTo(section),
      builder: (context, hovered) {
        final highlighted = isActive || hovered;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: highlighted
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
                child: Text(section.label),
              ),
              const SizedBox(height: 6),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                height: 2,
                width: isActive ? 20 : (hovered ? 10 : 0),
                decoration: BoxDecoration(
                  gradient: AppColors.gradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class MobileNavDrawer extends StatelessWidget {
  const MobileNavDrawer({super.key, required this.onResumePressed});

  final VoidCallback onResumePressed;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NavigationCubit>();
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: BlocBuilder<NavigationCubit, NavigationState>(
            buildWhen: (prev, curr) => prev.activeSection != curr.activeSection,
            builder: (context, state) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final section in PortfolioSection.navItems)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      section.label,
                      style: AppText.heading(22).copyWith(
                        color: state.activeSection == section
                            ? AppColors.accent
                            : AppColors.textPrimary,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      cubit.goTo(section);
                    },
                  ),
                const SizedBox(height: 32),
                PillButton(
                  label: 'Download Resume',
                  icon: Icons.download_rounded,
                  onPressed: onResumePressed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
