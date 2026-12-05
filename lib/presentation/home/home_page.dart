import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/file_download.dart';
import '../../data/portfolio_data.dart';
import '../navigation/navigation_cubit.dart';
import '../navigation/portfolio_section.dart';
import '../navigation/scroll_service.dart';
import '../widgets/animated_background.dart';
import '../widgets/back_to_top_button.dart';
import '../widgets/nav_bar.dart';
import '../widgets/scroll_progress_bar.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => ScrollService(),
      dispose: (service) => service.dispose(),
      child: BlocProvider(
        create: (context) => NavigationCubit(context.read<ScrollService>()),
        child: const _HomeView(),
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  void _downloadResume() =>
      downloadAsset(PortfolioData.resumeAsset, PortfolioData.resumeFileName);

  Widget _sectionFor(PortfolioSection section) => switch (section) {
    PortfolioSection.home => HeroSection(onResumePressed: _downloadResume),
    PortfolioSection.about => const AboutSection(),
    PortfolioSection.skills => const SkillsSection(),
    PortfolioSection.projects => const ProjectsSection(),
    PortfolioSection.experience => const ExperienceSection(),
    PortfolioSection.contact => const ContactSection(),
  };

  @override
  Widget build(BuildContext context) {
    final scrollService = context.read<ScrollService>();

    return Scaffold(
      endDrawer: MobileNavDrawer(onResumePressed: _downloadResume),
      body: Stack(
        children: [
          const Positioned.fill(child: AnimatedBackground()),
          SingleChildScrollView(
            controller: scrollService.controller,
            child: Column(
              children: [
                for (final section in PortfolioSection.values)
                  KeyedSubtree(
                    key: scrollService.keys[section],
                    child: _sectionFor(section),
                  ),
                const Footer(),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                NavBar(onResumePressed: _downloadResume),
                const ScrollProgressBar(),
              ],
            ),
          ),
          Positioned(
            right: 24 + MediaQuery.paddingOf(context).right,
            bottom: 24 + MediaQuery.paddingOf(context).bottom,
            child: const BackToTopButton(),
          ),
        ],
      ),
    );
  }
}
