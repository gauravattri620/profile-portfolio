import 'package:flutter_bloc/flutter_bloc.dart';

import 'navigation_state.dart';
import 'portfolio_section.dart';
import 'scroll_service.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit(this._scrollService) : super(const NavigationState()) {
    _scrollService.controller.addListener(_onScroll);
  }

  final ScrollService _scrollService;

  void _onScroll() {
    final position = _scrollService.controller.position;
    final max = position.maxScrollExtent;
    emit(
      state.copyWith(
        scrollProgress: max > 0 ? (position.pixels / max).clamp(0.0, 1.0) : 0,
        isScrolled: position.pixels > 20,
        showBackToTop: position.pixels > position.viewportDimension * 0.8,
        activeSection: _scrollService.visibleSection(),
      ),
    );
  }

  Future<void> goTo(PortfolioSection section) async {
    emit(state.copyWith(activeSection: section));
    await _scrollService.scrollTo(section);
  }

  Future<void> backToTop() => _scrollService.scrollToTop();

  @override
  Future<void> close() {
    _scrollService.controller.removeListener(_onScroll);
    return super.close();
  }
}
