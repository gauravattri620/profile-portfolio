import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/presentation/widgets/magnetic.dart';
import 'package:portfolio/presentation/widgets/tilt.dart';

Widget _host(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

Matrix4 _transformUnder<T>(WidgetTester tester) => tester
    .widget<Transform>(
      find
          .descendant(of: find.byType(T), matching: find.byType(Transform))
          .first,
    )
    .transform;

void main() {
  const box = SizedBox(width: 100, height: 40, key: Key('target'));

  testWidgets(
    'Magnetic pulls toward the pointer, capped at maxOffset, and resets on exit',
    (tester) async {
      await tester.pumpWidget(_host(const Magnetic(maxOffset: 8, child: box)));
      final center = tester.getCenter(find.byKey(const Key('target')));

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(center + const Offset(10, 0));
      await tester.pumpAndSettle();
      expect(
        _transformUnder<Magnetic>(tester).getTranslation().x,
        closeTo(3, 0.01),
      );

      await mouse.moveTo(center + const Offset(49, 0));
      await tester.pumpAndSettle();
      expect(
        _transformUnder<Magnetic>(tester).getTranslation().x,
        closeTo(8, 0.01),
      );

      await mouse.moveTo(Offset.zero);
      await tester.pumpAndSettle();
      expect(_transformUnder<Magnetic>(tester).getTranslation().x, 0);
    },
  );

  testWidgets('Tilt rotates on hover and flattens on exit', (tester) async {
    await tester.pumpWidget(_host(const Tilt(child: box)));
    final topRight = tester.getTopRight(find.byKey(const Key('target')));

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(topRight + const Offset(-2, 2));
    await tester.pumpAndSettle();
    expect(_transformUnder<Tilt>(tester).isIdentity(), isFalse);

    await mouse.moveTo(Offset.zero);
    await tester.pumpAndSettle();
    expect(_transformUnder<Tilt>(tester).storage[8], closeTo(0, 1e-9));
    expect(_transformUnder<Tilt>(tester).storage[2], closeTo(0, 1e-9));
  });

  testWidgets('effects are disabled when reduced motion is requested', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: const Center(
            child: Magnetic(child: Tilt(child: box)),
          ),
        ),
      ),
    );
    expect(
      find.descendant(
        of: find.byType(Magnetic),
        matching: find.byType(Transform),
      ),
      findsNothing,
    );
  });
}
