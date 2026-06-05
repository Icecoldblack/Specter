import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import 'app_icon.dart';

/// The floating bottom tab bar (`TabBar` in the prototype). The active tab
/// follows the live accent colour. A gradient fade lets content scroll under it.
class SpecterTabBar extends StatelessWidget {
  const SpecterTabBar({
    super.key,
    required this.current,
    required this.onChanged,
  });

  final SpecterTab current;
  final ValueChanged<SpecterTab> onChanged;

  static const _tabs = [
    (SpecterTab.home, 'Haunt', SpecterIconName.home),
    (SpecterTab.feed, 'Feed', SpecterIconName.feed),
    (SpecterTab.invest, 'Redeem', SpecterIconName.invest),
    (SpecterTab.streaks, 'Streaks', SpecterIconName.streak),
  ];

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;

    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        10,
        16,
        16 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [SpecterColors.eggshell, Color(0x00F4F1E8)],
          stops: [0.62, 1],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        decoration: BoxDecoration(
          color: SpecterColors.paper,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: SpecterColors.paperEdge),
          boxShadow: SpecterShadows.card,
        ),
        child: Row(
          children: [
            for (final (tab, label, icon) in _tabs)
              Expanded(
                child: _TabButton(
                  label: label,
                  icon: icon,
                  active: tab == current,
                  accent: accent,
                  onTap: () => onChanged(tab),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.icon,
    required this.active,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final SpecterIconName icon;
  final bool active;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? accent : SpecterColors.inkSoft;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(icon, size: 23, color: color, strokeWidth: active ? 2.4 : 2),
            const SizedBox(height: 3),
            Text(
              label,
              style: SpecterText.sans(
                size: 11,
                weight: active ? FontWeight.w800 : FontWeight.w600,
                color: color,
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
