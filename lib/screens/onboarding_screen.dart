import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/tone.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import '../widgets/app_icon.dart';
import '../widgets/ghost.dart';
import '../widgets/primitives.dart';
import '../widgets/specter_switch.dart';

/// The menacing welcome: meet Specter, link spending, pick your shame
/// sensitivity, and grant the right to be judged 24/7.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _totalSteps = 4;
  static const _banks = [
    'Chase',
    'Bank of America',
    'American Express',
    'Wells Fargo',
    'Apple Card',
  ];

  int _step = 0;
  final Set<String> _selectedBanks = {};
  bool _judge = true;

  bool get _anyBank => _selectedBanks.isNotEmpty;

  void _toggleBank(String name) => setState(() {
        _selectedBanks.contains(name)
            ? _selectedBanks.remove(name)
            : _selectedBanks.add(name);
      });

  void _finish() {
    final state = context.read<AppState>();
    state.setOnboarded(true);
    state.setTab(SpecterTab.home);
  }

  @override
  Widget build(BuildContext context) {
    // A Scaffold (Material) ancestor is required so text inherits the theme's
    // text style; without it, Flutter paints every Text with the debug
    // fallback style — the tell-tale yellow double underline.
    return Scaffold(
      backgroundColor: SpecterColors.eggshell,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            children: [
              const SizedBox(height: 24),
              _OnbDots(step: _step, total: _totalSteps),
              const SizedBox(height: 18),
              Expanded(
                child: _buildStep(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context) {
    return switch (_step) {
      0 => _intro(),
      1 => _connect(),
      2 => _sensitivity(context),
      _ => _permission(),
    };
  }

  // STEP 0 — intro
  Widget _intro() {
    return _StepColumn(
      center: true,
      content: [
        const Ghost(mood: GhostMood.smug, size: 150),
        const SizedBox(height: 24),
        Text(
          'SPECTER',
          textAlign: TextAlign.center,
          style: SpecterText.sans(
            size: 13,
            weight: FontWeight.w800,
            color: SpecterColors.forest,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'I’m going to watch every dollar you waste.',
          textAlign: TextAlign.center,
          style: SpecterText.sans(
            size: 30,
            weight: FontWeight.w800,
            letterSpacing: -1,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Text(
            'I haunt your spending and nag you into investing the difference. '
            'You will resent me. You will also retire.',
            textAlign: TextAlign.center,
            style: SpecterText.sans(
              size: 15.5,
              color: SpecterColors.inkSoft,
              height: 1.5,
            ),
          ),
        ),
      ],
      footer: SpecterButton(
        label: 'Let the haunting begin',
        size: BtnSize.lg,
        full: true,
        icon: const AppIcon(
          SpecterIconName.arrowR,
          size: 20,
          color: Colors.white,
          strokeWidth: 2.4,
        ),
        onPressed: () => setState(() => _step = 1),
      ),
    );
  }

  // STEP 1 — connect spending
  Widget _connect() {
    return _StepColumn(
      content: [
        const Ghost(mood: GhostMood.neutral, size: 64, float: false),
        const SizedBox(height: 14),
        Text(
          'Show me your weaknesses.',
          style: SpecterText.sans(
            size: 26,
            weight: FontWeight.w800,
            letterSpacing: -0.6,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Link the accounts you bleed money from. I read every transaction. '
          'That’s the whole point.',
          style: SpecterText.sans(
            size: 14.5,
            color: SpecterColors.inkSoft,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (var i = 0; i < _banks.length; i++)
                _BankRow(
                  name: _banks[i],
                  selected: _selectedBanks.contains(_banks[i]),
                  showTopBorder: i != 0,
                  onTap: () => _toggleBank(_banks[i]),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(
              SpecterIconName.lock,
              size: 15,
              color: SpecterColors.inkSoft,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'Bank-grade encryption. I judge, I don’t steal.',
                style: SpecterText.sans(
                  size: 12.5,
                  color: SpecterColors.inkSoft,
                ),
              ),
            ),
          ],
        ),
      ],
      footer: SpecterButton(
        label: _anyBank ? 'Continue' : 'Skip — I’ll find them anyway',
        size: BtnSize.lg,
        full: true,
        icon: const AppIcon(
          SpecterIconName.arrowR,
          size: 20,
          color: Colors.white,
          strokeWidth: 2.4,
        ),
        onPressed: () => setState(() => _step = 2),
      ),
    );
  }

  // STEP 2 — shame sensitivity
  Widget _sensitivity(BuildContext context) {
    const opts = [
      (
        ToneLevel.mild,
        'Light teasing. A disappointed sigh, at most.',
        GhostMood.neutral,
      ),
      (
        ToneLevel.spicy,
        'Sharp, eye-rolling commentary. The default haunt.',
        GhostMood.smug,
      ),
      (
        ToneLevel.brutal,
        'No mercy. I will say the quiet part loudly.',
        GhostMood.furious,
      ),
    ];
    final state = context.watch<AppState>();

    return _StepColumn(
      content: [
        const Ghost(mood: GhostMood.smug, size: 64, float: false),
        const SizedBox(height: 14),
        Text(
          'How much should it hurt?',
          style: SpecterText.sans(
            size: 26,
            weight: FontWeight.w800,
            letterSpacing: -0.6,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Pick your shame sensitivity. You can crank it up later, once the '
          'gentle version stops working.',
          style: SpecterText.sans(
            size: 14.5,
            color: SpecterColors.inkSoft,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        for (final (tone, desc, mood) in opts) ...[
          _ToneOption(
            tone: tone,
            description: desc,
            mood: mood,
            selected: state.tone == tone,
            onTap: () => state.setTone(tone),
          ),
          const SizedBox(height: 11),
        ],
      ],
      footer: SpecterButton(
        label: 'Continue',
        size: BtnSize.lg,
        full: true,
        icon: const AppIcon(
          SpecterIconName.arrowR,
          size: 20,
          color: Colors.white,
          strokeWidth: 2.4,
        ),
        onPressed: () => setState(() => _step = 3),
      ),
    );
  }

  // STEP 3 — permission / ready
  Widget _permission() {
    return _StepColumn(
      center: true,
      content: [
        const Ghost(mood: GhostMood.smug, size: 140),
        const SizedBox(height: 20),
        Text(
          'One last thing.',
          textAlign: TextAlign.center,
          style: SpecterText.sans(
            size: 28,
            weight: FontWeight.w800,
            letterSpacing: -0.8,
            height: 1.18,
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Text(
            'Let me send notifications the moment you slip. Lock screen, home '
            'screen, your conscience — all of it.',
            textAlign: TextAlign.center,
            style: SpecterText.sans(
              size: 15,
              color: SpecterColors.inkSoft,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () => setState(() => _judge = !_judge),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: SpecterColors.paper,
              borderRadius: BorderRadius.circular(SpecterRadii.md),
              border: Border.all(color: SpecterColors.paperEdge),
            ),
            child: Row(
              children: [
                const AppIcon(
                  SpecterIconName.bell,
                  size: 22,
                  color: SpecterColors.forest,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Allow Specter to judge you 24/7',
                    style: SpecterText.sans(
                      size: 14.5,
                      weight: FontWeight.w700,
                    ),
                  ),
                ),
                SpecterSwitch(
                  value: _judge,
                  onChanged: (v) => setState(() => _judge = v),
                  width: 48,
                  height: 29,
                ),
              ],
            ),
          ),
        ),
      ],
      footer: SpecterButton(
        label: 'Enter Specter',
        variant: BtnVariant.dark,
        size: BtnSize.lg,
        full: true,
        icon: const AppIcon(
          SpecterIconName.eye,
          size: 20,
          color: SpecterColors.eggshell,
          strokeWidth: 2.2,
        ),
        onPressed: _finish,
      ),
    );
  }
}

/// Step progress dots (`OnbDots`).
class _OnbDots extends StatelessWidget {
  const _OnbDots({required this.step, required this.total});

  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < total; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3.5),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: i == step ? 22 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: i == step
                    ? SpecterColors.forest
                    : SpecterColors.paperEdge,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
      ],
    );
  }
}

/// Shared step layout: a scrollable body plus a pinned footer button.
class _StepColumn extends StatelessWidget {
  const _StepColumn({
    required this.content,
    required this.footer,
    this.center = false,
  });

  final List<Widget> content;
  final Widget footer;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment:
                  center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
              children: [
                if (center) const SizedBox(height: 40),
                ...content,
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        footer,
        const SizedBox(height: 24),
      ],
    );
  }
}

class _BankRow extends StatelessWidget {
  const _BankRow({
    required this.name,
    required this.selected,
    required this.showTopBorder,
    required this.onTap,
  });

  final String name;
  final bool selected;
  final bool showTopBorder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Two-letter monogram: first letters of the first two words, or the first
    // two letters when it's a single word. (`substring(0, 2)` alone throws on
    // short names like "Chase".)
    final words = name.split(' ').where((w) => w.isNotEmpty).toList();
    final String initials;
    if (words.length >= 2) {
      initials = (words[0][0] + words[1][0]).toUpperCase();
    } else {
      final word = words.isEmpty ? name : words.first;
      initials = word.substring(0, word.length >= 2 ? 2 : word.length)
          .toUpperCase();
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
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
                color: selected
                    ? SpecterColors.forest
                    : SpecterColors.eggshell2,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Text(
                initials,
                style: SpecterText.sans(
                  size: 13,
                  weight: FontWeight.w800,
                  color: selected ? Colors.white : SpecterColors.inkSoft,
                ),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                name,
                style: SpecterText.sans(size: 15, weight: FontWeight.w700),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? SpecterColors.forest : Colors.transparent,
                border: selected
                    ? null
                    : Border.all(color: SpecterColors.paperEdge, width: 2),
              ),
              child: selected
                  ? const AppIcon(
                      SpecterIconName.check,
                      size: 15,
                      color: Colors.white,
                      strokeWidth: 3,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _ToneOption extends StatelessWidget {
  const _ToneOption({
    required this.tone,
    required this.description,
    required this.mood,
    required this.selected,
    required this.onTap,
  });

  final ToneLevel tone;
  final String description;
  final GhostMood mood;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? SpecterColors.mintWash : SpecterColors.paper,
          borderRadius: BorderRadius.circular(SpecterRadii.md),
          border: Border.all(
            color: selected ? SpecterColors.forest : SpecterColors.paperEdge,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Ghost(
              mood: mood,
              size: 42,
              float: false,
              color: tone == ToneLevel.brutal
                  ? SpecterColors.clay
                  : SpecterColors.forest,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tone.longLabel,
                    style: SpecterText.sans(
                      size: 15.5,
                      weight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: SpecterText.sans(
                      size: 12.8,
                      color: SpecterColors.inkSoft,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 8),
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: SpecterColors.forest,
                  shape: BoxShape.circle,
                ),
                child: const AppIcon(
                  SpecterIconName.check,
                  size: 15,
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
