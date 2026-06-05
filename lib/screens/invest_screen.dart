import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/specter_copy.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import '../util/format.dart';
import '../widgets/app_icon.dart';
import '../widgets/ghost.dart';
import '../widgets/growth_chart.dart';
import '../widgets/primitives.dart';
import '../widgets/specter_switch.dart';

/// "Redeem" — the portfolio screen where Specter finally approves of you.
class InvestScreen extends StatelessWidget {
  const InvestScreen({super.key, required this.onOpenSettings});

  final VoidCallback onOpenSettings;

  static const _holdings = [
    _HoldingData(
      'VTI',
      'Total US Market',
      'The boring backbone',
      '58',
      2425.88,
      SpecterColors.forest,
    ),
    _HoldingData(
      'VXUS',
      'International',
      'Hedging your bets',
      '22',
      920.16,
      SpecterColors.sage,
    ),
    _HoldingData(
      'BND',
      'Bonds',
      'For when you panic',
      '12',
      501.91,
      SpecterColors.inkSoft,
    ),
    _HoldingData(
      'SPT',
      'The Spite Fund',
      'Every skipped latte, compounding',
      '8',
      334.60,
      SpecterColors.clay,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final praise = investPraise(state.tone);
    const total = 4182.55;

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        padding: const EdgeInsets.only(top: 14, bottom: 124),
        children: [
          AppHeader(
            subtitle: 'Redemption',
            title: 'Portfolio',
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
                // Value + chart.
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SectionLabel('Total value'),
                                const SizedBox(height: 6),
                                Text(
                                  money(total),
                                  style: SpecterText.mono(
                                    size: 38,
                                    letterSpacing: -1,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Tag(
                                      label: '+18.4%',
                                      icon: AppIcon(
                                        SpecterIconName.invest,
                                        size: 13,
                                        color: SpecterColors.forest,
                                        strokeWidth: 2.6,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'all time',
                                      style: SpecterText.sans(
                                        size: 12.5,
                                        color: SpecterColors.inkSoft,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Ghost(mood: GhostMood.proud, size: 66),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const GrowthChart(),
                    ],
                  ),
                ),

                // Praise.
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: SpecterColors.mintWash,
                    borderRadius: BorderRadius.circular(SpecterRadii.md),
                  ),
                  child: Row(
                    children: [
                      const Ghost(
                        mood: GhostMood.proud,
                        size: 40,
                        float: false,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          praise,
                          style: SpecterText.sans(
                            size: 14,
                            weight: FontWeight.w600,
                            color: SpecterColors.forestDeep,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Guilt invested / prompts obeyed.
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
                              const SectionLabel('Guilt invested', size: 11),
                              const SizedBox(height: 8),
                              Text(
                                money(247, decimals: 0),
                                style: SpecterText.mono(
                                  size: 24,
                                  color: SpecterColors.forest,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'this month, from shame',
                                style: SpecterText.sans(
                                  size: 12,
                                  color: SpecterColors.inkSoft,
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
                              const SectionLabel('Prompts obeyed', size: 11),
                              const SizedBox(height: 8),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '14',
                                      style: SpecterText.mono(size: 24),
                                    ),
                                    TextSpan(
                                      text: '/19',
                                      style: SpecterText.mono(
                                        size: 15,
                                        color: SpecterColors.inkSoft,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '74% compliance',
                                style: SpecterText.sans(
                                  size: 12,
                                  color: SpecterColors.inkSoft,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Auto-invest toggle.
                AppCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Shame-to-Invest',
                              style: SpecterText.sans(
                                size: 15.5,
                                weight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Every time you ignore me, I auto-move that '
                              'amount into your portfolio. You’re welcome.',
                              style: SpecterText.sans(
                                size: 13,
                                color: SpecterColors.inkSoft,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      SpecterSwitch(
                        value: state.autoInvest,
                        onChanged: state.setAutoInvest,
                      ),
                    ],
                  ),
                ),

                // Holdings.
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(4, 6, 4, 8),
                      child: SectionLabel('Holdings'),
                    ),
                    AppCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < _holdings.length; i++)
                            _HoldingRow(
                              data: _holdings[i],
                              showTopBorder: i != 0,
                            ),
                        ],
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

class _HoldingData {
  const _HoldingData(
    this.ticker,
    this.name,
    this.note,
    this.pct,
    this.value,
    this.color,
  );

  final String ticker;
  final String name;
  final String note;
  final String pct;
  final double value;
  final Color color;
}

class _HoldingRow extends StatelessWidget {
  const _HoldingRow({required this.data, required this.showTopBorder});

  final _HoldingData data;
  final bool showTopBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        border: showTopBorder
            ? const Border(top: BorderSide(color: SpecterColors.paperEdge))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: data.color,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              data.ticker,
              style: SpecterText.sans(
                size: 12,
                weight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name,
                  style: SpecterText.sans(size: 14.5, weight: FontWeight.w700),
                ),
                const SizedBox(height: 1),
                Text(
                  data.note,
                  style: SpecterText.sans(
                    size: 12.2,
                    color: SpecterColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(money(data.value), style: SpecterText.mono(size: 14.5)),
              Text(
                '${data.pct}%',
                style: SpecterText.sans(size: 12, color: SpecterColors.inkSoft),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
