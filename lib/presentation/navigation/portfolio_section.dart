enum PortfolioSection {
  home('Home'),
  about('About'),
  skills('Skills'),
  projects('Projects'),
  experience('Experience'),
  contact('Contact');

  const PortfolioSection(this.label);

  final String label;

  static List<PortfolioSection> get navItems =>
      values.where((s) => s != home).toList();
}
