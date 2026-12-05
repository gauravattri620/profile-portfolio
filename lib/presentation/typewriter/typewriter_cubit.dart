import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'typewriter_state.dart';

class TypewriterCubit extends Cubit<TypewriterState> {
  TypewriterCubit(
    this.words, {
    this.typeDelay = const Duration(milliseconds: 90),
    this.deleteDelay = const Duration(milliseconds: 40),
    this.holdDelay = const Duration(milliseconds: 1600),
    this.nextWordDelay = const Duration(milliseconds: 300),
  })  : assert(words.isNotEmpty),
        super(const TypewriterState()) {
    _schedule(nextWordDelay);
  }

  final List<String> words;
  final Duration typeDelay;
  final Duration deleteDelay;
  final Duration holdDelay;
  final Duration nextWordDelay;

  Timer? _timer;

  String get currentText =>
      words[state.wordIndex].substring(0, state.visibleChars);

  void _schedule(Duration delay) {
    _timer?.cancel();
    _timer = Timer(delay, _tick);
  }

  void _tick() {
    if (isClosed) return;
    final word = words[state.wordIndex];

    if (!state.isDeleting) {
      final chars = state.visibleChars + 1;
      final finished = chars >= word.length;
      emit(state.copyWith(visibleChars: chars, isDeleting: finished));
      _schedule(finished ? holdDelay : typeDelay);
      return;
    }

    final chars = state.visibleChars - 1;
    if (chars > 0) {
      emit(state.copyWith(visibleChars: chars));
      _schedule(deleteDelay);
      return;
    }

    emit(TypewriterState(wordIndex: (state.wordIndex + 1) % words.length));
    _schedule(nextWordDelay);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
