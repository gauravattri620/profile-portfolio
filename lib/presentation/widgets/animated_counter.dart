import 'package:flutter/material.dart';

import 'scroll_visibility_mixin.dart';

class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({super.key, required this.value, required this.style});

  final String value;
  final TextStyle style;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin, ScrollVisibilityMixin {
  static final _pattern = RegExp(r'^(\d+)(.*)$');

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutExpo,
  );

  late final RegExpMatch? _match = _pattern.firstMatch(widget.value);

  @override
  void onVisible() => _controller.forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final match = _match;
    if (match == null) return Text(widget.value, style: widget.style);

    final target = int.parse(match.group(1)!);
    final suffix = match.group(2)!;
    return AnimatedBuilder(
      animation: _curve,
      builder: (context, _) => Text(
        '${(target * _curve.value).round()}$suffix',
        style: widget.style,
      ),
    );
  }
}
