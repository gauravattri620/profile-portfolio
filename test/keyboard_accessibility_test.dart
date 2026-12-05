import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/presentation/widgets/hover_builder.dart';

void main() {
  Widget host(List<Widget> children) => MaterialApp(
    home: Scaffold(body: Column(children: children)),
  );

  testWidgets('tappable HoverBuilder is reachable with Tab and activates', (
    tester,
  ) async {
    var taps = 0;
    final highlights = <bool>[];

    await tester.pumpWidget(
      host([
        HoverBuilder(
          onTap: () => taps++,
          builder: (context, highlighted) {
            highlights.add(highlighted);
            return const SizedBox(width: 40, height: 40);
          },
        ),
      ]),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(highlights.last, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(taps, 2);
  });

  testWidgets('HoverBuilder without onTap is skipped by Tab', (tester) async {
    var taps = 0;

    await tester.pumpWidget(
      host([
        HoverBuilder(builder: (context, _) => const SizedBox(height: 40)),
        HoverBuilder(
          onTap: () => taps++,
          builder: (context, _) => const SizedBox(width: 40, height: 40),
        ),
      ]),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(taps, 1);
  });

  testWidgets('tappable HoverBuilder is announced as a button', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();

    await tester.pumpWidget(
      host([
        HoverBuilder(
          onTap: () {},
          builder: (context, _) => const Text('Resume'),
        ),
      ]),
    );

    expect(
      tester.getSemantics(find.text('Resume')),
      matchesSemantics(
        label: 'Resume',
        isButton: true,
        isFocusable: true,
        hasTapAction: true,
        hasFocusAction: true,
      ),
    );
    semantics.dispose();
  });
}
