import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class Tilt extends StatefulWidget {
  const Tilt({
    super.key,
    required this.child,
    this.maxAngle = 0.12,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
  });

  final Widget child;
  final double maxAngle;
  final BorderRadius borderRadius;

  @override
  State<Tilt> createState() => _TiltState();
}

class _TiltState extends State<Tilt> {
  Offset _pointer = Offset.zero;
  bool _hovering = false;

  void _onHover(PointerHoverEvent event) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final size = box.size;
    setState(() {
      _hovering = true;
      _pointer = Offset(
        (event.localPosition.dx / size.width * 2 - 1).clamp(-1.0, 1.0),
        (event.localPosition.dy / size.height * 2 - 1).clamp(-1.0, 1.0),
      );
    });
  }

  void _reset(PointerExitEvent _) => setState(() {
    _hovering = false;
    _pointer = Offset.zero;
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;

    return MouseRegion(
      onHover: _onHover,
      onExit: _reset,
      child: TweenAnimationBuilder<Offset>(
        tween: Tween(begin: Offset.zero, end: _pointer),
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        builder: (context, pointer, child) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateX(pointer.dy * widget.maxAngle)
            ..rotateY(-pointer.dx * widget.maxAngle),
          child: Stack(
            children: [
              child!,
              Positioned.fill(
                child: IgnorePointer(
                  child: AnimatedOpacity(
                    opacity: _hovering ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: widget.borderRadius,
                        gradient: RadialGradient(
                          center: Alignment(pointer.dx, pointer.dy),
                          radius: 0.9,
                          colors: [
                            AppColors.accentLight.withValues(alpha: 0.12),
                            AppColors.accentLight.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        child: widget.child,
      ),
    );
  }
}
