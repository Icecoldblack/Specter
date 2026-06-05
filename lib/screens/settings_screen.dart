import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/tone.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../theme/typography.dart';
import '../widgets/app_icon.dart';
import '../widgets/primitives.dart';

/// Specter's settings — what the prototype exposed as a floating "Tweaks"
/// panel, rebuilt as a proper screen: personality, notification style, theme,
/// and the shame-moment shortcuts.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final accent = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: SpecterColors.eggshell,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header.
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 14, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tweaks',
                      style: SpecterText.sans(
                        size: 30,
                        weight: FontWeight.w800,
                        letterSpacing: -0.8,
                      ),
                    ),
                  ),
                  _CircleButton(
                    icon: SpecterIconName.x,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 32),
                children: [
                  const _SectionLabel('Personality'),
                  _SegmentedRow<ToneLevel>(
                    value: state.tone,
                    options: ToneLevel.values,
                    labelOf: (t) => t.label,
                    onChanged: state.setTone,
                  ),
                  const SizedBox(height: 14),
                  AppCard(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Specter Score',
                              style: SpecterText.sans(
                                size: 15,
                                weight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${state.score}',
                              style: SpecterText.mono(size: 15, color: accent),
                            ),
                          ],
                        ),
                        SliderTheme(
                          data: SliderThemeData(
                            activeTrackColor: accent,
                            thumbColor: accent,
                            inactiveTrackColor: SpecterColors.mintWash,
                            overlayColor: accent.withValues(alpha: 0.12),
                            trackHeight: 4,
                          ),
                          child: Slider(
                            value: state.score.toDouble(),
                            min: 0,
                            max: 100,
                            onChanged: (v) => state.setScore(v.round()),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),
                  const _SectionLabel('Notification style'),
                  _ChipWrap<NotifStyle>(
                    value: state.notifStyle,
                    options: NotifStyle.values,
                    labelOf: (n) => n.label,
                    onChanged: state.setNotifStyle,
                  ),
                  const SizedBox(height: 14),
                  SpecterButton(
                    label: 'Trigger a shame moment',
                    full: true,
                    icon: const AppIcon(
                      SpecterIconName.bell,
                      size: 19,
                      color: Colors.white,
                      strokeWidth: 2.2,
                    ),
                    onPressed: () {
                      state.requestOverlay(OverlayRequest.shame);
                      Navigator.of(context).pop();
                    },
                  ),
                  const SizedBox(height: 10),
                  SpecterButton(
                    label: 'Preview lock screen',
                    variant: BtnVariant.ghost,
                    full: true,
                    onPressed: () {
                      state.requestOverlay(OverlayRequest.lock);
                      Navigator.of(context).pop();
                    },
                  ),

                  const SizedBox(height: 22),
                  const _SectionLabel('Theme'),
                  _AccentSwatches(
                    value: state.accent,
                    onChanged: state.setAccent,
                  ),

                  const SizedBox(height: 22),
                  const _SectionLabel('Flow'),
                  SpecterButton(
                    label: 'Replay onboarding',
                    variant: BtnVariant.ghost,
                    full: true,
                    onPressed: () {
                      state.replayOnboarding();
                      Navigator.of(context).pop();
                    },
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

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
      child: SectionLabel(text),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final SpecterIconName icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: SpecterColors.paper,
          shape: BoxShape.circle,
          border: Border.all(color: SpecterColors.paperEdge),
        ),
        child: AppIcon(icon, size: 18, color: SpecterColors.inkSoft),
      ),
    );
  }
}

/// Equal-width segmented selector (used for the three tone levels).
class _SegmentedRow<T> extends StatelessWidget {
  const _SegmentedRow({
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final T value;
  final List<T> options;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: SpecterColors.paper,
        borderRadius: BorderRadius.circular(SpecterRadii.sm),
        border: Border.all(color: SpecterColors.paperEdge),
      ),
      child: Row(
        children: [
          for (final option in options)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(option),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: option == value ? accent : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    labelOf(option),
                    style: SpecterText.sans(
                      size: 14,
                      weight: FontWeight.w700,
                      color: option == value
                          ? Colors.white
                          : SpecterColors.inkSoft,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Wrapping chip selector (used for the four notification styles).
class _ChipWrap<T> extends StatelessWidget {
  const _ChipWrap({
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final T value;
  final List<T> options;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 9,
      runSpacing: 9,
      children: [
        for (final option in options)
          GestureDetector(
            onTap: () => onChanged(option),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: option == value
                    ? SpecterColors.forestDeep
                    : SpecterColors.paper,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: option == value
                      ? SpecterColors.forestDeep
                      : SpecterColors.paperEdge,
                ),
              ),
              child: Text(
                labelOf(option),
                style: SpecterText.sans(
                  size: 14,
                  weight: FontWeight.w700,
                  color: option == value ? Colors.white : SpecterColors.ink,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _AccentSwatches extends StatelessWidget {
  const _AccentSwatches({required this.value, required this.onChanged});

  final Color value;
  final ValueChanged<Color> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final color in AppState.accentOptions)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => onChanged(color),
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: color.toARGB32() == value.toARGB32()
                        ? SpecterColors.ink
                        : Colors.transparent,
                    width: 3,
                  ),
                  boxShadow: SpecterShadows.card,
                ),
                child: color.toARGB32() == value.toARGB32()
                    ? const AppIcon(
                        SpecterIconName.check,
                        size: 20,
                        color: Colors.white,
                        strokeWidth: 2.6,
                      )
                    : null,
              ),
            ),
          ),
      ],
    );
  }
}
