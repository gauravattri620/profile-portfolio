import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/layout/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/portfolio_data.dart';
import '../../navigation/navigation_cubit.dart';
import '../../navigation/portfolio_section.dart';
import '../../typewriter/typewriter_cubit.dart';
import '../../widgets/gradient_text.dart';
import '../../widgets/hover_builder.dart';
import '../../widgets/pill_button.dart';
import '../../widgets/reveal.dart';
import '../../widgets/section_container.dart';
import '../../widgets/social_icon_button.dart';
import '../../widgets/typewriter_text.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onResumePressed});

  final VoidCallback onResumePressed;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final safeArea = MediaQuery.paddingOf(context);
    final intro = _HeroIntro(onResumePressed: onResumePressed, mobile: mobile);

    return BlocProvider(
      create: (_) => TypewriterCubit(PortfolioData.roles),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.sizeOf(context).height,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ContentWidth(
              padding: EdgeInsets.fromLTRB(
                mobile ? 20 : 40,
                Breakpoints.navBarHeight + safeArea.top + 40,
                mobile ? 20 : 40,
                (mobile ? 100 : 80) + safeArea.bottom,
              ),
              child: mobile
                  ? Column(
                      children: [
                        const Reveal(child: _Avatar(size: 200)),
                        const SizedBox(height: 40),
                        intro,
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(child: intro),
                        const SizedBox(width: 60),
                        const Reveal(
                          delay: Duration(milliseconds: 300),
                          offset: Offset(0.1, 0),
                          child: _Avatar(size: 340),
                        ),
                      ],
                    ),
            ),
            Positioned(
              bottom: 28 + safeArea.bottom,
              child: const _ScrollHint(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroIntro extends StatelessWidget {
  const _HeroIntro({required this.onResumePressed, required this.mobile});

  final VoidCallback onResumePressed;
  final bool mobile;

  static const _step = Duration(milliseconds: 120);

  @override
  Widget build(BuildContext context) {
    final align = mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = mobile ? TextAlign.center : TextAlign.start;
    final wrapAlign = mobile ? WrapAlignment.center : WrapAlignment.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        Reveal(
          delay: _step * 1,
          child: Text("Hi there, I'm", style: AppText.label(size: 16)),
        ),
        const SizedBox(height: 16),
        Reveal(
          delay: _step * 2,
          child: GradientText(
            PortfolioData.name,
            textAlign: textAlign,
            style: AppText.heading(mobile ? 46 : 78),
          ),
        ),
        const SizedBox(height: 12),
        Reveal(
          delay: _step * 3,
          child: TypewriterText(
            style: AppText.heading(mobile ? 24 : 40)
                .copyWith(color: AppColors.textSecondary),
          ),
        ),
        const SizedBox(height: 24),
        Reveal(
          delay: _step * 4,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              PortfolioData.tagline,
              textAlign: textAlign,
              style: AppText.body(size: mobile ? 16 : 18),
            ),
          ),
        ),
        const SizedBox(height: 40),
        Reveal(
          delay: _step * 5,
          child: Wrap(
            alignment: wrapAlign,
            spacing: 16,
            runSpacing: 16,
            children: [
              PillButton(
                label: 'Download Resume',
                icon: Icons.download_rounded,
                onPressed: onResumePressed,
              ),
              PillButton.outlined(
                label: 'View Projects',
                icon: Icons.arrow_forward_rounded,
                onPressed: () => context.read<NavigationCubit>().goTo(
                  PortfolioSection.projects,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        Reveal(
          delay: _step * 6,
          child: Wrap(
            alignment: wrapAlign,
            spacing: 14,
            children: [
              for (final link in PortfolioData.socials)
                SocialIconButton(link: link),
            ],
          ),
        ),
      ],
    );
  }
}

class _Avatar extends StatefulWidget {
  const _Avatar({required this.size});

  final double size;

  @override
  State<_Avatar> createState() => _AvatarState();
}

class _AvatarState extends State<_Avatar> with TickerProviderStateMixin {
  late final AnimationController _rotation = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  )..repeat();

  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat(reverse: true);

  late final Animation<double> _floatCurve = CurvedAnimation(
    parent: _float,
    curve: Curves.easeInOut,
  );

  static const _photo = AssetImage(PortfolioData.profileImage);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(_photo, context, onError: (_, _) {});
  }

  @override
  void dispose() {
    _rotation.dispose();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    return AnimatedBuilder(
      animation: _floatCurve,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, -12 + 24 * _floatCurve.value),
        child: child,
      ),
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.35),
                    blurRadius: 90,
                    spreadRadius: 4,
                  ),
                ],
              ),
            ),
            RotationTransition(
              turns: _rotation,
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      AppColors.accentLight,
                      AppColors.accent,
                      AppColors.accentDeep,
                      Colors.transparent,
                      AppColors.accentLight,
                    ],
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(size * 0.035),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.accentDeep, AppColors.accent],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
              alignment: Alignment.center,
              child: ClipOval(
                child: Image(
                  image: _photo,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  semanticLabel: PortfolioData.name,
                  errorBuilder: (context, error, stackTrace) =>
                      _Initials(size: size),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Initials extends StatelessWidget {
  const _Initials({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        PortfolioData.initials,
        style: AppText.heading(size * 0.3).copyWith(color: Colors.white),
      ),
    );
  }
}

class _ScrollHint extends StatefulWidget {
  const _ScrollHint();

  @override
  State<_ScrollHint> createState() => _ScrollHintState();
}

class _ScrollHintState extends State<_ScrollHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounce = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _bounce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: () => context.read<NavigationCubit>().goTo(PortfolioSection.about),
      builder: (context, hovered) => AnimatedBuilder(
        animation: _bounce,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, 8 * Curves.easeInOut.transform(_bounce.value)),
          child: child,
        ),
        child: Column(
          children: [
            Text(
              'scroll',
              style: AppText.label(
                size: 12,
                color: hovered ? AppColors.accent : AppColors.textSecondary,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: hovered ? AppColors.accent : AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
