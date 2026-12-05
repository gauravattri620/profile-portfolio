import 'package:equatable/equatable.dart';

class Stat extends Equatable {
  const Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  List<Object?> get props => [value, label];
}
