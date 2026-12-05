import 'package:flutter/widgets.dart';

mixin ScrollVisibilityMixin<T extends StatefulWidget> on State<T> {
  ScrollPosition? _position;
  bool _hasBecomeVisible = false;

  double get visibilityThreshold => 0.92;

  void onVisible();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_checkVisibility);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_checkVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (_hasBecomeVisible || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return;

    final top = box.localToGlobal(Offset.zero).dy;
    if (top > MediaQuery.sizeOf(context).height * visibilityThreshold) return;

    _hasBecomeVisible = true;
    _position?.removeListener(_checkVisibility);
    onVisible();
  }

  @override
  void dispose() {
    _position?.removeListener(_checkVisibility);
    super.dispose();
  }
}
