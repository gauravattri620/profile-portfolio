import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/link_launcher.dart';
import '../../data/models/project.dart';
import 'hover_builder.dart';

class StoreButton extends StatelessWidget {
  const StoreButton({super.key, required this.link});

  final StoreLink link;

  IconData get _icon => switch (link.store) {
    Store.googlePlay => Icons.android_rounded,
    Store.appStore => Icons.apple,
  };

  String get _label {
    final store = switch (link.store) {
      Store.googlePlay => 'Google Play',
      Store.appStore => 'App Store',
    };
    final parts = [store, ?link.label, if (!link.isLive) 'Coming soon'];
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final url = link.url;
    if (url == null) return _body(hovered: false, enabled: false);

    return HoverBuilder(
      onTap: () => openLink(url),
      builder: (context, hovered) => _body(hovered: hovered, enabled: true),
    );
  }

  Widget _body({required bool hovered, required bool enabled}) {
    final foreground = !enabled
        ? AppColors.textSecondary.withValues(alpha: 0.6)
        : hovered
        ? AppColors.onAccent
        : AppColors.textPrimary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: hovered ? AppColors.accent : AppColors.surfaceRaised,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: hovered
              ? AppColors.accent
              : AppColors.border.withValues(alpha: enabled ? 1 : 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 16, color: foreground),
          const SizedBox(width: 8),
          Text(
            _label,
            style: TextStyle(
              color: foreground,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
