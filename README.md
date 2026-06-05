# Specter 👻

A sleek, ominous ghost that haunts your spending and nags you into investing.
Specter watches every dollar you waste and escalates from smug to brutal —
redemption comes only through investing the difference.

This is a **Flutter** implementation of the Specter design prototype
(eggshell + forest-green theme, expressive ghost mascot, five connected screens
plus the flagship "shame moment"). The original HTML/CSS/JS prototype it was
built from lives in [`_design_extract/`](_design_extract/) for reference.

## Features

- **Onboarding** — Specter introduces itself, you link spending, and pick your
  *shame sensitivity* (Gentle / Sarcastic / Brutal).
- **Haunt (home)** — a Specter Score ring whose ghost shifts proud → smug →
  disappointed → furious as your score drops, plus "wasted this week" vs.
  "had you invested".
- **The Feed** — every transaction judged with escalating ghost commentary.
- **Redeem** — portfolio with a growth chart, "guilt invested", and the
  *Shame-to-Invest* auto-toggle (including a *Spite Fund*).
- **Streaks** — a days-clean counter and trophies like *Latte Abstainer* and the
  shameful *Coward*.
- **The shame moment** — an in-app full-screen callout *and* a lock-screen push
  mockup, restyled by notification style (Minimal / Haunt / Receipt / Tabloid).
- **Tweaks** — a settings screen to change tone, notification style, accent
  colour, and the Specter Score (with shortcuts to trigger a shame moment,
  preview the lock screen, or replay onboarding).

## Running (iOS)

```bash
flutter pub get
flutter run            # with an iOS Simulator or device selected
```

The mascot, icons, charts, and score ring are all hand-drawn with
`CustomPainter` (no image assets). Fonts — Hanken Grotesk + Spline Sans Mono —
are pulled at runtime via `google_fonts`, so the first launch needs a network
connection.

## Project structure

```
lib/
├─ main.dart                  # bootstraps SharedPreferences + the AppState provider
├─ app.dart                   # MaterialApp, theme (accent → primary), onboarding gate
├─ models/
│  ├─ tone.dart               # ToneLevel + NotifStyle enums
│  └─ transaction.dart        # judged-transaction model
├─ data/
│  └─ specter_copy.dart       # Specter's voice: transactions + per-tone copy
├─ state/
│  └─ app_state.dart          # ChangeNotifier: settings, navigation, overlays (persisted)
├─ theme/
│  ├─ tokens.dart             # colours, radii, shadows
│  └─ typography.dart         # Hanken Grotesk / Spline Sans Mono text styles
├─ widgets/
│  ├─ ghost.dart              # the five-mood mascot (CustomPainter)
│  ├─ app_icon.dart           # geometric line-icon set
│  ├─ primitives.dart         # buttons, cards, tags, header
│  ├─ score_ring.dart         # animated Specter Score ring
│  ├─ growth_chart.dart       # portfolio line/area chart
│  ├─ specter_switch.dart     # pill toggle
│  ├─ specter_tab_bar.dart    # floating bottom tab bar
│  └─ notif_tokens.dart       # per-notification-style styling
└─ screens/
   ├─ onboarding_screen.dart
   ├─ home_screen.dart
   ├─ feed_screen.dart
   ├─ invest_screen.dart
   ├─ streaks_screen.dart
   ├─ shame_overlay.dart      # full-screen shame callout + push card
   ├─ lock_screen.dart        # lock-screen push mockup
   ├─ settings_screen.dart    # the "Tweaks" panel, as a screen
   └─ root_shell.dart         # tabs + tab bar + overlays
```

## Notes

- Bank linking and transaction tracking are mocked (no real data connection).
- Investment projections use a flat 7% / 30-year assumption, purely for effect.
