import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class GradientText extends StatelessWidget {
  GradientText(
    String text, {
    super.key,
    required TextStyle style,
    TextAlign? textAlign,
  }) : child = Text(text, style: style, textAlign: textAlign);

  const GradientText.builder({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: AppColors.textGradient.createShader,
      child: child,
    );
  }
}
