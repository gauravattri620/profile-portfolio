import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../typewriter/typewriter_cubit.dart';
import '../typewriter/typewriter_state.dart';

class TypewriterText extends StatefulWidget {
  const TypewriterText({super.key, required this.style});

  final TextStyle style;

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _caret = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 530),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _caret.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocBuilder<TypewriterCubit, TypewriterState>(
          builder: (context, _) => Text(
            context.read<TypewriterCubit>().currentText,
            style: widget.style,
          ),
        ),
        FadeTransition(
          opacity: _caret,
          child: Text(
            '|',
            style: widget.style.copyWith(fontWeight: FontWeight.w300),
          ),
        ),
      ],
    );
  }
}
