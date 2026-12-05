import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _BlobPainter(_controller),
        size: Size.infinite,
      ),
    );
  }
}

class _BlobPainter extends CustomPainter {
  _BlobPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  static const _gridGap = 32.0;
  static final _dotPaint = Paint()
    ..color = AppColors.accentLight.withValues(alpha: 0.04);

  @override
  void paint(Canvas canvas, Size size) {
    _paintGlow(canvas, size);
    _paintGrid(canvas, size);

    final angle = animation.value * 2 * math.pi;
    final w = size.width;
    final h = size.height;
    final radius = math.max(w, h) * 0.22;

    _paintBlob(
      canvas,
      AppColors.accentDeep,
      radius,
      Offset(
        w * (0.2 + 0.08 * math.sin(angle)),
        h * (0.25 + 0.1 * math.cos(angle)),
      ),
    );
    _paintBlob(
      canvas,
      AppColors.accent,
      radius * 1.1,
      Offset(
        w * (0.8 + 0.08 * math.cos(angle * 1.3)),
        h * (0.3 + 0.12 * math.sin(angle)),
      ),
    );
    _paintBlob(
      canvas,
      AppColors.accentNavy,
      radius * 0.9,
      Offset(
        w * (0.55 + 0.12 * math.sin(angle * 0.7)),
        h * (0.85 + 0.06 * math.cos(angle)),
      ),
    );
  }

  void _paintGlow(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(0.7, -1),
        radius: 1.2,
        colors: [AppColors.backgroundGlow, AppColors.background],
        stops: [0, 0.6],
      ).createShader(rect);
    canvas.drawRect(rect, paint);
  }

  void _paintGrid(Canvas canvas, Size size) {
    for (double x = 0; x < size.width; x += _gridGap) {
      for (double y = 0; y < size.height; y += _gridGap) {
        canvas.drawCircle(Offset(x, y), 1, _dotPaint);
      }
    }
  }

  void _paintBlob(Canvas canvas, Color color, double radius, Offset center) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.16)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.6);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_BlobPainter oldDelegate) => false;
}
