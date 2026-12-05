import 'package:flutter/material.dart';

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
    if (context == null) return;
    await Scrollable.ensureVisible(context, duration: _duration, curve: _curve);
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
