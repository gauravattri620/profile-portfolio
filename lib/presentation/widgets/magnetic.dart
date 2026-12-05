import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class Magnetic extends StatefulWidget {
  const Magnetic({
    super.key,
    required this.child,
    this.strength = 0.3,
    this.maxOffset = 8,
  });

  final Widget child;
  final double strength;
  final double maxOffset;

  @override
  State<Magnetic> createState() => _MagneticState();
}

class _MagneticState extends State<Magnetic> {
  Offset _offset = Offset.zero;

  void _onHover(PointerHoverEvent event) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final pull =
        (event.localPosition - box.size.center(Offset.zero)) * widget.strength;
    final distance = pull.distance;
    setState(() {
      _offset = distance > widget.maxOffset
          ? pull / distance * widget.maxOffset
          : pull;
    });
  }

  void _reset(PointerExitEvent _) => setState(() => _offset = Offset.zero);

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;

    return MouseRegion(
      onHover: _onHover,
      onExit: _reset,
      child: TweenAnimationBuilder<Offset>(
        tween: Tween(begin: Offset.zero, end: _offset),
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        builder: (context, offset, child) =>
            Transform.translate(offset: offset, child: child),
        child: widget.child,
      ),
    );
  }
}
