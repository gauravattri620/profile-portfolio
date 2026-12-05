import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/data/portfolio_data.dart';
import 'package:portfolio/presentation/navigation/navigation_cubit.dart';
import 'package:portfolio/presentation/navigation/portfolio_section.dart';
import 'package:portfolio/presentation/navigation/scroll_service.dart';
import 'package:portfolio/presentation/widgets/nav_bar.dart';

void main() {
  testWidgets('logo is hidden on the hero and appears past it', (tester) async {
    tester.view.physicalSize = const Size(1920, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final scrollService = ScrollService();
    final cubit = NavigationCubit(scrollService);
    addTearDown(() async {
      await cubit.close();
      scrollService.dispose();
    });

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(
          value: cubit,
          child: Scaffold(body: NavBar(onResumePressed: () {})),
        ),
      ),
    );

    double logoOpacity() => tester
        .widget<AnimatedOpacity>(
          find
              .ancestor(
                of: find.text(PortfolioData.name),
                matching: find.byType(AnimatedOpacity),
              )
              .first,
        )
        .opacity;

    expect(logoOpacity(), 0);

    await cubit.goTo(PortfolioSection.about);
    await tester.pumpAndSettle();
    expect(logoOpacity(), 1);
  });
}
