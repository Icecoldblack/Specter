import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/onboarding_screen.dart';
import 'screens/root_shell.dart';
import 'state/app_state.dart';
import 'theme/tokens.dart';
import 'theme/typography.dart';

/// Root of the Specter app. The live accent colour flows through the theme's
/// primary, so every `primary` button and active tab tracks it automatically.
class SpecterApp extends StatelessWidget {
  const SpecterApp({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = context.select<AppState, Color>((s) => s.accent);

    return MaterialApp(
      title: 'Specter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Bundled Hanken Grotesk drives every default text style — no runtime
        // font fetch, so there's no first-frame flash or offline breakage.
        fontFamily: SpecterText.sansFamily,
        scaffoldBackgroundColor: SpecterColors.eggshell,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          primary: accent,
          brightness: Brightness.light,
        ),
      ),
      home: const _OnboardingGate(),
    );
  }
}

/// Routes between onboarding and the signed-in shell based on persisted state.
class _OnboardingGate extends StatelessWidget {
  const _OnboardingGate();

  @override
  Widget build(BuildContext context) {
    final onboarded = context.select<AppState, bool>((s) => s.onboarded);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: onboarded
          ? const RootShell(key: ValueKey('shell'))
          : const OnboardingScreen(key: ValueKey('onboarding')),
    );
  }
}
