import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../data/specter_copy.dart';
import '../models/tone.dart';
import '../theme/typography.dart';
import '../widgets/app_icon.dart';
import 'shame_overlay.dart';

/// A mocked iOS lock screen stacked with Specter's push notifications — the
/// other half of the flagship "shame moment".
class LockScreen extends StatelessWidget {
  const LockScreen({
    super.key,
    required this.tone,
    required this.notifStyle,
    required this.onDismiss,
  });

  final ToneLevel tone;
  final NotifStyle notifStyle;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final pushes = [kTransactions[0], kTransactions[1]];
    const white70 = Color(0xB3FFFFFF);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.3,
          colors: [Color(0xFF2F4A37), Color(0xFF1A2A20), Color(0xFF0E1812)],
          stops: [0, 0.55, 1],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 14),
            // Clock block.
            const AppIcon(
              SpecterIconName.lock,
              size: 20,
              color: white70,
            ),
            const SizedBox(height: 8),
            Text(
              'Tuesday, June 3',
              style: SpecterText.sans(
                size: 15,
                weight: FontWeight.w600,
                color: const Color(0xD9FFFFFF),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '9:41',
              style: SpecterText.sans(
                size: 78,
                weight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -2,
                height: 1,
              ),
            ),
            const SizedBox(height: 26),
            // Notifications.
            Text(
              'Specter has notes. 2 of them.',
              style: SpecterText.sans(
                size: 12.5,
                weight: FontWeight.w600,
                color: const Color(0x8CFFFFFF),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: pushes.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, i) => PushCard(
                  txn: pushes[i],
                  tone: tone,
                  notifStyle: notifStyle,
                ),
              ),
            ),
            // Dismiss.
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
              child: GestureDetector(
                onTap: onDismiss,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x29FFFFFF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Open Specter',
                            style: SpecterText.sans(
                              size: 15,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const AppIcon(
                            SpecterIconName.arrowR,
                            size: 18,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
