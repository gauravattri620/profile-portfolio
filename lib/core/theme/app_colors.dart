import 'package:flutter/material.dart';

abstract final class AppColors {
  static const background = Color(0xFF071526);
  static const backgroundGlow = Color(0xFF0D3A66);
  static const surface = Color(0xFF0C2038);
  static const surfaceRaised = Color(0xFF0F2A48);
  static const border = Color(0xFF1F3A5A);
  static const textPrimary = Color(0xFFEAF4FF);
  static const textSecondary = Color(0xFF9DB5CF);

  static const accent = Color(0xFF13B9FD);
  static const accentLight = Color(0xFF7DD9FF);
  static const accentDeep = Color(0xFF0175C2);
  static const accentNavy = Color(0xFF02569B);
  static const onAccent = Color(0xFF04203A);

  static const gradient = LinearGradient(
    colors: [accentDeep, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const textGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
