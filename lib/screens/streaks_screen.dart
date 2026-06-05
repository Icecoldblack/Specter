import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/specter_copy.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import '../util/format.dart';
import '../widgets/app_icon.dart';
import '../widgets/ghost.dart';
import '../widgets/primitives.dart';

/// "Streaks" — discipline streaks and (dubious) achievements.
class StreaksScreen extends StatelessWidget {
  const StreaksScreen({super.key, required this.onOpenSettings});

  final VoidCallback onOpenSettings;

  static const _days = [
    ('M', true),
    ('T', true),
    ('W', true),
    ('T', false),
    ('F', true),
    ('S', true),
    ('S', true),
  ];

  static const _badges = [
    _BadgeData(
      SpecterIconName.check,
      'Latte Abstainer',
      '7 days, no café',
      earned: true,
    ),
    _BadgeData(
      SpecterIconName.bolt,
      'Impulse Slayer',
      'Killed 5 carts mid-checkout',
      earned: true,
    ),
    _BadgeData(
      SpecterIconName.invest,
      'The Spite Fund',
      '\$300 invested out of spite',
      earned: true,
    ),
    _BadgeData(
      SpecterIconName.skull,
      'The Coward',
      'Ignored 3 of my prompts',
      earned: true,
      shameful: true,
    ),
    _BadgeData(
      SpecterIconName.streak,
      '30-Day Monk',
      'A full month of restraint',
      earned: false,
    ),
    _BadgeData(
      SpecterIconName.card,
      'Cold Turkey',
      'Freeze all cards for a week',
      earned: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final taunt = streakTaunt(context.watch<AppState>().tone);

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.only(top: 14, bottom: 124),
        children: [
          AppHeader(
            subtitle: 'Discipline',
            title: 'Streaks',
            trailing: HeaderButton(
              icon: SpecterIconName.sliders,
              onTap: onOpenSettings,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              spacing: 14,
              children: [
                // Streak hero.
                AppCard(
                  padding: const EdgeInsets.all(22),
                  border: false,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [SpecterColors.forestDeep, Color(0xFF20382B)],
                  ),
                  child: Column(
                    children: [
                      const Ghost(
                        mood: GhostMood.proud,
                        size: 84,
                        color: SpecterColors.mint,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          const AppIcon(
                            SpecterIconName.bolt,
                            size: 30,
                            color: SpecterColors.gold,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '12',
                            style: SpecterText.mono(
                              size: 54,
                              color: Colors.white,
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'days without a stupid purchase',
                        style: SpecterText.sans(
                          size: 17,
                          weight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        taunt,
                        textAlign: TextAlign.center,
                        style: SpecterText.sans(
                          size: 13,
                          color: Colors.white.withValues(alpha: 0.62),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (final (label, ok) in _days)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                              ),
                              child: _DayDot(label: label, ok: ok),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Best streak / resisted.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 14,
                    children: [
                      Expanded(
                        child: AppCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionLabel('Longest streak', size: 11),
                              const SizedBox(height: 8),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '21 ',
                                      style: SpecterText.mono(size: 24),
                                    ),
                                    TextSpan(
                                      text: 'days',
                                      style: SpecterText.sans(
                                        size: 14,
                                        color: SpecterColors.inkSoft,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: AppCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SectionLabel('Resisted', size: 11),
                              const SizedBox(height: 8),
                              Text(
                                money(612, decimals: 0),
                                style: SpecterText.mono(
                                  size: 24,
                                  color: SpecterColors.forest,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Achievements.
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(4, 6, 4, 2),
                    child: SectionLabel('Trophies & accusations'),
                  ),
                ),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.12,
                  children: [for (final badge in _badges) _Badge(data: badge)],
                ),

                Text(
                  'Specter awards trophies grudgingly.',
                  style: SpecterText.sans(
                    size: 12,
                    weight: FontWeight.w600,
                    color: SpecterColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({required this.label, required this.ok});

  final String label;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: ok ? SpecterColors.mint : const Color(0xE6B0563B),
            shape: BoxShape.circle,
          ),
          child: ok
              ? const AppIcon(
                  SpecterIconName.check,
                  size: 16,
                  color: SpecterColors.forestDeep,
                  strokeWidth: 3,
                )
              : const AppIcon(
                  SpecterIconName.x,
                  size: 14,
                  color: Colors.white,
                  strokeWidth: 3,
                ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: SpecterText.sans(
            size: 11,
            weight: FontWeight.w700,
            color: Colors.white.withValues(alpha: 0.55),
          ),
        ),
      ],
    );
  }
}

class _BadgeData {
  const _BadgeData(
    this.icon,
    this.name,
    this.desc, {
    required this.earned,
    this.shameful = false,
  });

  final SpecterIconName icon;
  final String name;
  final String desc;
  final bool earned;
  final bool shameful;
}

class _Badge extends StatelessWidget {
  const _Badge({required this.data});

  final _BadgeData data;

  @override
  Widget build(BuildContext context) {
    final ring = data.shameful ? SpecterColors.clay : SpecterColors.forest;
    final circleBg = data.earned
        ? (data.shameful ? SpecterColors.clayWash : SpecterColors.mintWash)
        : const Color(0x0D000000);

    return Opacity(
      opacity: data.earned ? 1 : 0.55,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: data.earned ? SpecterColors.paper : SpecterColors.eggshell2,
          borderRadius: BorderRadius.circular(SpecterRadii.md),
          border: Border.all(
            color: data.earned ? SpecterColors.paperEdge : Colors.transparent,
          ),
          boxShadow: data.earned ? SpecterShadows.card : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: circleBg,
                shape: BoxShape.circle,
              ),
              child: data.earned
                  ? AppIcon(data.icon, size: 26, color: ring, strokeWidth: 2.2)
                  : const AppIcon(
                      SpecterIconName.lock,
                      size: 22,
                      color: SpecterColors.inkSoft,
                    ),
            ),
            const SizedBox(height: 10),
            Text(
              data.name,
              textAlign: TextAlign.center,
              style: SpecterText.sans(
                size: 13.5,
                weight: FontWeight.w800,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              data.desc,
              textAlign: TextAlign.center,
              style: SpecterText.sans(
                size: 11.5,
                color: SpecterColors.inkSoft,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
