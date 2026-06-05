import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/specter_copy.dart';
import '../models/tone.dart';
import '../models/transaction.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import '../util/format.dart';
import '../widgets/app_icon.dart';
import '../widgets/ghost.dart';
import '../widgets/primitives.dart';
import '../widgets/score_ring.dart';

/// The "Haunt" dashboard — your Specter Score, weekly waste, and latest crimes.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenShame,
    required this.onOpenLock,
    required this.onOpenSettings,
  });

  final void Function(Transaction) onOpenShame;
  final VoidCallback onOpenLock;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final tone = state.tone;
    final score = state.score;
    final accent = Theme.of(context).colorScheme.primary;
    final mood = moodForScore(score);
    final verdict = homeVerdict(tone);
    final danger = score < 40;

    const wasted = 247.0;
    const ifInvested = 18420.0;
    final haunts = [kTransactions[0], kTransactions[2], kTransactions[5]];

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.only(top: 14, bottom: 124),
        children: [
          AppHeader(
            subtitle: 'Tuesday, June 3',
            title: 'Good morning.',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                HeaderButton(
                  icon: SpecterIconName.sliders,
                  onTap: onOpenSettings,
                ),
                const SizedBox(width: 8),
                HeaderButton(
                  icon: SpecterIconName.bell,
                  label: 'Lock screen',
                  onTap: onOpenLock,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              spacing: 14,
              children: [
                // Score card.
                AppCard(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      const SectionLabel('Your Specter Score'),
                      ScoreRing(score: score, mood: mood, accent: accent),
                      Transform.translate(
                        offset: const Offset(0, -6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '$score',
                              style: SpecterText.mono(
                                size: 40,
                                color: danger
                                    ? SpecterColors.clay
                                    : SpecterColors.forestDeep,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '/ 100',
                              style: SpecterText.sans(
                                size: 16,
                                weight: FontWeight.w600,
                                color: SpecterColors.inkSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        verdict.line,
                        textAlign: TextAlign.center,
                        style: SpecterText.sans(
                          size: 18.5,
                          weight: FontWeight.w800,
                          letterSpacing: -0.4,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        verdict.sub,
                        textAlign: TextAlign.center,
                        style: SpecterText.sans(
                          size: 13.5,
                          color: SpecterColors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),

                // Waste vs. invest.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 14,
                    children: [
                      Expanded(
                        child: _StatCard(
                          label: 'Wasted this week',
                          value: money(wasted),
                          valueColor: SpecterColors.clay,
                          note: 'on things you forgot already',
                        ),
                      ),
                      Expanded(
                        child: _StatCard(
                          label: 'Had you invested',
                          value: money(ifInvested, decimals: 0),
                          valueColor: SpecterColors.forest,
                          note: 'by 2056, at 7% / yr',
                        ),
                      ),
                    ],
                  ),
                ),

                // Redemption CTA.
                AppCard(
                  padding: const EdgeInsets.all(18),
                  border: false,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [SpecterColors.forest, SpecterColors.forestDeep],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Redeem yourself.',
                        style: SpecterText.sans(
                          size: 17,
                          weight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Move this week’s waste into your portfolio. '
                        'I’ll stop glaring.',
                        style: SpecterText.sans(
                          size: 13.5,
                          color: Colors.white.withValues(alpha: 0.72),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SpecterButton(
                        label: 'Invest ${money(wasted)} now',
                        variant: BtnVariant.soft,
                        full: true,
                        icon: const AppIcon(
                          SpecterIconName.invest,
                          size: 19,
                          color: SpecterColors.forestDeep,
                          strokeWidth: 2.4,
                        ),
                        onPressed: () => state.setTab(SpecterTab.invest),
                      ),
                    ],
                  ),
                ),

                // Latest hauntings.
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 6, 4, 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SectionLabel('Latest hauntings'),
                          GestureDetector(
                            onTap: () => state.setTab(SpecterTab.feed),
                            child: Text(
                              'See all',
                              style: SpecterText.sans(
                                size: 13,
                                weight: FontWeight.w700,
                                color: SpecterColors.forest,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < haunts.length; i++)
                            _HauntRow(
                              txn: haunts[i],
                              tone: tone,
                              showTopBorder: i != 0,
                              onTap: () => onOpenShame(haunts[i]),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: Text(
                        'Tap a haunting to face Specter →',
                        style: SpecterText.sans(
                          size: 12,
                          weight: FontWeight.w600,
                          color: SpecterColors.inkSoft,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.note,
  });

  final String label;
  final String value;
  final Color valueColor;
  final String note;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(label, size: 11),
          const SizedBox(height: 8),
          Text(value, style: SpecterText.mono(size: 26, color: valueColor)),
          const SizedBox(height: 2),
          Text(
            note,
            style: SpecterText.sans(size: 12, color: SpecterColors.inkSoft),
          ),
        ],
      ),
    );
  }
}

class _HauntRow extends StatelessWidget {
  const _HauntRow({
    required this.txn,
    required this.tone,
    required this.showTopBorder,
    required this.onTap,
  });

  final Transaction txn;
  final ToneLevel tone;
  final bool showTopBorder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final danger = txn.mood == GhostMood.furious;
    final iconColor = txn.good
        ? SpecterColors.forest
        : (danger ? SpecterColors.clay : SpecterColors.forest);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          border: showTopBorder
              ? const Border(top: BorderSide(color: SpecterColors.paperEdge))
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: txn.good
                    ? SpecterColors.mintWash
                    : SpecterColors.eggshell2,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Ghost(
                mood: txn.mood,
                size: 30,
                float: false,
                color: iconColor,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          txn.merchant,
                          style: SpecterText.sans(
                            size: 14.5,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${txn.good ? '' : '−'}${money(txn.amount)}',
                        style: SpecterText.mono(
                          size: 14.5,
                          color: txn.good
                              ? SpecterColors.forest
                              : SpecterColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    txn.say(tone),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: SpecterText.sans(
                      size: 12.8,
                      color: SpecterColors.inkSoft,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
