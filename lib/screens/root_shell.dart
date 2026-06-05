import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/specter_copy.dart';
import '../models/transaction.dart';
import '../state/app_state.dart';
import '../widgets/specter_tab_bar.dart';
import 'feed_screen.dart';
import 'home_screen.dart';
import 'invest_screen.dart';
import 'lock_screen.dart';
import 'settings_screen.dart';
import 'shame_overlay.dart';
import 'streaks_screen.dart';

/// The signed-in shell: the four tabs, the floating tab bar, and the two
/// full-screen overlays (the shame moment and the lock screen).
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  late final AppState _state = context.read<AppState>();

  Transaction? _shameTxn;
  bool _showLock = false;

  @override
  void initState() {
    super.initState();
    _state.addListener(_handleOverlayRequest);
  }

  @override
  void dispose() {
    _state.removeListener(_handleOverlayRequest);
    super.dispose();
  }

  /// Settings can ask the shell to present an overlay from another route.
  void _handleOverlayRequest() {
    switch (_state.overlay) {
      case OverlayRequest.shame:
        _state.clearOverlay();
        setState(() => _shameTxn = kFirstSin);
      case OverlayRequest.lock:
        _state.clearOverlay();
        setState(() => _showLock = true);
      case OverlayRequest.none:
        break;
    }
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  Widget _screenFor(SpecterTab tab) {
    return switch (tab) {
      SpecterTab.home => HomeScreen(
          onOpenShame: (txn) => setState(() => _shameTxn = txn),
          onOpenLock: () => setState(() => _showLock = true),
          onOpenSettings: _openSettings,
        ),
      SpecterTab.feed => FeedScreen(
          onOpenShame: (txn) => setState(() => _shameTxn = txn),
          onOpenSettings: _openSettings,
        ),
      SpecterTab.invest => InvestScreen(onOpenSettings: _openSettings),
      SpecterTab.streaks => StreaksScreen(onOpenSettings: _openSettings),
    };
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final hasOverlay = _shameTxn != null || _showLock;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F1E8),
      body: Stack(
        children: [
          // Active tab — re-mounts (and fades) on change, like the prototype.
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween(
                    begin: const Offset(0, 0.03),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: KeyedSubtree(
                key: ValueKey(state.tab),
                child: _screenFor(state.tab),
              ),
            ),
          ),

          // Floating tab bar.
          Align(
            alignment: Alignment.bottomCenter,
            child: SpecterTabBar(
              current: state.tab,
              onChanged: state.setTab,
            ),
          ),

          // Overlays.
          Positioned.fill(
            child: IgnorePointer(
              ignoring: !hasOverlay,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                child: _overlayLayer(state),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _overlayLayer(AppState state) {
    if (_shameTxn != null) {
      return ShameOverlay(
        key: const ValueKey('shame'),
        txn: _shameTxn!,
        tone: state.tone,
        notifStyle: state.notifStyle,
        onInvest: () {
          setState(() => _shameTxn = null);
          state.setTab(SpecterTab.invest);
        },
        onDismiss: () => setState(() => _shameTxn = null),
      );
    }
    if (_showLock) {
      return LockScreen(
        key: const ValueKey('lock'),
        tone: state.tone,
        notifStyle: state.notifStyle,
        onDismiss: () => setState(() => _showLock = false),
      );
    }
    return const SizedBox.shrink(key: ValueKey('none'));
  }
}
