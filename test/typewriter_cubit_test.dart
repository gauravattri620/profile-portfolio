import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/presentation/typewriter/typewriter_cubit.dart';
import 'package:portfolio/presentation/typewriter/typewriter_state.dart';

void main() {
  const tick = Duration(milliseconds: 10);

  TypewriterCubit buildCubit() => TypewriterCubit(
        const ['ab', 'c'],
        typeDelay: tick,
        deleteDelay: tick,
        holdDelay: tick,
        nextWordDelay: tick,
      );

  test('types a word, deletes it and moves to the next one', () {
    fakeAsync((async) {
      final cubit = buildCubit();
      final states = <TypewriterState>[];
      final subscription = cubit.stream.listen(states.add);

      async.elapse(tick * 4);

      expect(states, const [
        TypewriterState(visibleChars: 1),
        TypewriterState(visibleChars: 2, isDeleting: true),
        TypewriterState(visibleChars: 1, isDeleting: true),
        TypewriterState(wordIndex: 1),
      ]);

      subscription.cancel();
      cubit.close();
    });
  });

  test('wraps back to the first word', () {
    fakeAsync((async) {
      final cubit = buildCubit();
      async.elapse(tick * 6);
      expect(cubit.state, const TypewriterState());
      expect(cubit.currentText, isEmpty);
      cubit.close();
    });
  });
}
