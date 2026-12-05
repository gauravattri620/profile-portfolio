import 'package:equatable/equatable.dart';

class Project extends Equatable {
  const Project({
    required this.title,
    required this.description,
    required this.tags,
    this.link,
  });

  final String title;
  final String description;
  final List<String> tags;
  final String? link;

  @override
  List<Object?> get props => [title, description, tags, link];
}
