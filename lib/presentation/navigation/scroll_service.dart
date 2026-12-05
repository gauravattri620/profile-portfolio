import 'package:flutter/material.dart';

import '../../core/layout/breakpoints.dart';
import 'portfolio_section.dart';

class ScrollService {
  final ScrollController controller = ScrollController();
  final Map<PortfolioSection, GlobalKey> keys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };

  static const _duration = Duration(milliseconds: 900);
  static const _curve = Curves.easeInOutCubic;

  Future<void> scrollTo(PortfolioSection section) async {
    final context = keys[section]?.currentContext;
    final box = context?.findRenderObject() as RenderBox?;
    if (context == null || box == null || !controller.hasClients) return;

    final topInset =
        Breakpoints.navBarHeight + MediaQuery.paddingOf(context).top;
    final position = controller.position;
    final target =
        (position.pixels + box.localToGlobal(Offset.zero).dy - topInset).clamp(
          position.minScrollExtent,
          position.maxScrollExtent,
        );
    await controller.animateTo(target, duration: _duration, curve: _curve);
  }

  Future<void> scrollToTop() =>
      controller.animateTo(0, duration: _duration, curve: _curve);

  PortfolioSection visibleSection() {
    final threshold = controller.position.viewportDimension * 0.4;
    var current = PortfolioSection.home;
    for (final section in PortfolioSection.values) {
      final box =
          keys[section]?.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= threshold) current = section;
    }
    return current;
  }

  void dispose() => controller.dispose();
}
