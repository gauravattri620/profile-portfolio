import 'package:flutter/widgets.dart';

abstract final class Breakpoints {
  static const double mobile = 800;
  static const double compactNav = 960;
  static const double maxContentWidth = 1100;
  static const double navBarHeight = 72;
}

extension ResponsiveContext on BuildContext {
  bool get isMobile => MediaQuery.sizeOf(this).width < Breakpoints.mobile;

  bool get useCompactNav =>
      MediaQuery.sizeOf(this).width < Breakpoints.compactNav;
}
