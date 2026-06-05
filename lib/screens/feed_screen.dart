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

/// "The Feed" — every transaction judged, with escalating ghost commentary.
class FeedScreen extends StatelessWidget {
  const FeedScreen({
    super.key,
    required this.onOpenShame,
    required this.onOpenSettings,
  });

  final void Function(Transaction) onOpenShame;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final tone = context.watch<AppState>().tone;
    final judged = kTransactions
        .where((t) => !t.good)
        .fold<double>(0, (sum, t) => sum + t.amount);

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.only(top: 14, bottom: 124),
        children: [
          AppHeader(
            subtitle: 'Every swipe, witnessed',
            title: 'The Feed',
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
                _TallyBanner(judged: judged),
                for (final txn in kTransactions)
                  _FeedCard(txn: txn, tone: tone, onOpenShame: onOpenShame),
                Text(
                  'Specter reviewed 7 transactions. '
                  'It has opinions on all of them.',
                  textAlign: TextAlign.center,
                  style: SpecterText.sans(
                    size: 12,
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

class _TallyBanner extends StatelessWidget {
  const _TallyBanner({required this.judged});

  final double judged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: SpecterColors.forestDeep,
        borderRadius: BorderRadius.circular(SpecterRadii.md),
      ),
      child: Row(
        children: [
          const Ghost(
            mood: GhostMood.smug,
            size: 48,
            float: false,
            color: SpecterColors.mint,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JUDGED THIS WEEK',
                  style: SpecterText.sans(
                    size: 12.5,
                    weight: FontWeight.w700,
                    color: Colors.white.withValues(alpha: 0.65),
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  money(judged),
                  style: SpecterText.mono(size: 28, color: Colors.white),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 96,
            child: Text(
              '6 crimes, 1 act of decency',
              textAlign: TextAlign.right,
              style: SpecterText.sans(
                size: 12,
                color: Colors.white.withValues(alpha: 0.55),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedCard extends StatelessWidget {
  const _FeedCard({
    required this.txn,
    required this.tone,
    required this.onOpenShame,
  });

  final Transaction txn;
  final ToneLevel tone;
  final void Function(Transaction) onOpenShame;

  @override
  Widget build(BuildContext context) {
    final angry = txn.mood == GhostMood.furious;
    final accent = txn.good
        ? SpecterColors.forest
        : (angry ? SpecterColors.clay : SpecterColors.forest);

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 15, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: txn.good
                            ? SpecterColors.mintWash
                            : SpecterColors.eggshell2,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Ghost(
                        mood: txn.mood,
                        size: 32,
                        float: false,
                        color: accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Expanded(
                                child: Text(
                                  txn.merchant,
                                  style: SpecterText.sans(
                                    size: 16,
                                    weight: FontWeight.w800,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${txn.good ? '' : '−'}${money(txn.amount)}',
                                style: SpecterText.mono(
                                  size: 16,
                                  color: txn.good
                                      ? SpecterColors.forest
                                      : SpecterColors.ink,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Tag(
                                label: txn.category,
                                color: accent,
                                background: txn.good
                                    ? SpecterColors.mintWash
                                    : (angry
                                        ? SpecterColors.clayWash
                                        : SpecterColors.mintWash),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                txn.time,
                                style: SpecterText.sans(
                                  size: 12,
                                  color: SpecterColors.inkSoft,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Commentary speech bubble.
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: txn.good
                        ? SpecterColors.mintWash
                        : SpecterColors.eggshell2,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Specter: ',
                          style: SpecterText.sans(
                            size: 14,
                            weight: FontWeight.w800,
                            color: accent,
                            height: 1.45,
                          ),
                        ),
                        TextSpan(
                          text: txn.say(tone),
                          style: SpecterText.sans(size: 14, height: 1.45),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!txn.good)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onOpenShame(txn),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: SpecterColors.paperEdge),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '→ ',
                            style: SpecterText.sans(
                              size: 12.5,
                              weight: FontWeight.w600,
                              color: SpecterColors.inkSoft,
                            ),
                          ),
                          TextSpan(
                            text: money(txn.future, decimals: 0),
                            style: SpecterText.mono(size: 12.5, color: accent),
                          ),
                          TextSpan(
                            text: ' by 2056',
                            style: SpecterText.sans(
                              size: 12.5,
                              weight: FontWeight.w600,
                              color: SpecterColors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Atone',
                          style: SpecterText.sans(
                            size: 13,
                            weight: FontWeight.w800,
                            color: accent,
                          ),
                        ),
                        const SizedBox(width: 5),
                        AppIcon(
                          SpecterIconName.arrowR,
                          size: 16,
                          color: accent,
                          strokeWidth: 2.4,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
