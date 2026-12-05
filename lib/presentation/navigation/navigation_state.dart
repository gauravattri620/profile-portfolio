import 'package:equatable/equatable.dart';

import 'portfolio_section.dart';

class NavigationState extends Equatable {
  const NavigationState({
    this.activeSection = PortfolioSection.home,
    this.scrollProgress = 0,
    this.isScrolled = false,
    this.showBackToTop = false,
  });

  final PortfolioSection activeSection;
  final double scrollProgress;
  final bool isScrolled;
  final bool showBackToTop;

  NavigationState copyWith({
    PortfolioSection? activeSection,
    double? scrollProgress,
    bool? isScrolled,
    bool? showBackToTop,
  }) {
    return NavigationState(
      activeSection: activeSection ?? this.activeSection,
      scrollProgress: scrollProgress ?? this.scrollProgress,
      isScrolled: isScrolled ?? this.isScrolled,
      showBackToTop: showBackToTop ?? this.showBackToTop,
    );
  }

  @override
  List<Object?> get props => [
    activeSection,
    scrollProgress,
    isScrolled,
    showBackToTop,
  ];
}
