import 'package:equatable/equatable.dart';

enum Store { googlePlay, appStore }

class StoreLink extends Equatable {
  const StoreLink(this.store, {this.url, this.label});

  const StoreLink.comingSoon(this.store, {this.label}) : url = null;

  final Store store;
  final String? url;
  final String? label;

  bool get isLive => url != null;

  @override
  List<Object?> get props => [store, url, label];
}

class Project extends Equatable {
  const Project({
    required this.title,
    required this.year,
    required this.platform,
    required this.description,
    required this.role,
    required this.tags,
    required this.icon,
    this.links = const [],
  });

  final String title;
  final int year;
  final String platform;
  final String description;
  final String role;
  final List<String> tags;
  final String icon;
  final List<StoreLink> links;

  @override
  List<Object?> get props => [
    title,
    year,
    platform,
    description,
    role,
    tags,
    icon,
    links,
  ];
}
