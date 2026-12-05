import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/core/layout/breakpoints.dart';
import 'package:portfolio/presentation/navigation/navigation_cubit.dart';
import 'package:portfolio/presentation/navigation/scroll_service.dart';
import 'package:portfolio/presentation/widgets/nav_bar.dart';

void main() {
  testWidgets('NavBar sits below the status bar on notched phones', (
    tester,
  ) async {
    const statusBar = 47.0;
    final scrollService = ScrollService();
    addTearDown(scrollService.dispose);

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: statusBar);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => NavigationCubit(scrollService),
          child: Scaffold(body: NavBar(onResumePressed: () {})),
        ),
      ),
    );

    expect(
      tester.getSize(find.byType(NavBar)).height,
      Breakpoints.navBarHeight + statusBar,
    );
    expect(
      tester.getTopLeft(find.byIcon(Icons.menu_rounded)).dy,
      greaterThanOrEqualTo(statusBar),
    );
  });
}
