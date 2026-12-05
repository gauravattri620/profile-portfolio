import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../navigation/navigation_cubit.dart';

class ScrollProgressBar extends StatelessWidget {
  const ScrollProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.select(
      (NavigationCubit c) => c.state.scrollProgress,
    );
    return Align(
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: progress,
        child: Container(
          height: 3,
          decoration: const BoxDecoration(gradient: AppColors.gradient),
        ),
      ),
    );
  }
}
