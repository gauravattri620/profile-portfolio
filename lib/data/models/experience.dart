import 'package:equatable/equatable.dart';

class Experience extends Equatable {
  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.summary,
  });

  final String role;
  final String company;
  final String period;
  final String summary;

  @override
  List<Object?> get props => [role, company, period, summary];
}
