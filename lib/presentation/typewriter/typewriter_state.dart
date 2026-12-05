import 'package:equatable/equatable.dart';

class TypewriterState extends Equatable {
  const TypewriterState({
    this.wordIndex = 0,
    this.visibleChars = 0,
    this.isDeleting = false,
  });

  final int wordIndex;
  final int visibleChars;
  final bool isDeleting;

  TypewriterState copyWith({
    int? wordIndex,
    int? visibleChars,
    bool? isDeleting,
  }) {
    return TypewriterState(
      wordIndex: wordIndex ?? this.wordIndex,
      visibleChars: visibleChars ?? this.visibleChars,
      isDeleting: isDeleting ?? this.isDeleting,
    );
  }

  @override
  List<Object?> get props => [wordIndex, visibleChars, isDeleting];
}
