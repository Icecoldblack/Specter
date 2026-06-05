import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/tone.dart';
import '../theme/tokens.dart';

/// The four app tabs, in order.
enum SpecterTab { home, feed, invest, streaks }

/// A full-screen overlay the shell can be asked to present from anywhere
/// (including the settings screen).
enum OverlayRequest { none, shame, lock }

/// App-wide state: the settings the prototype exposed as "Tweaks" plus the
/// runtime bits (current tab, auto-invest, onboarding). Persisted across
/// launches, the way the prototype leaned on `localStorage`.
class AppState extends ChangeNotifier {
  AppState(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  // ── Settings ("Tweaks") ─────────────────────────────────────
  ToneLevel _tone = ToneLevel.spicy;
  NotifStyle _notifStyle = NotifStyle.haunt;
  int _score = 38;
  Color _accent = SpecterColors.forest;

  // ── Runtime ─────────────────────────────────────────────────
  bool _onboarded = false;
  SpecterTab _tab = SpecterTab.home;
  bool _autoInvest = true;
  OverlayRequest _overlay = OverlayRequest.none;

  ToneLevel get tone => _tone;
  NotifStyle get notifStyle => _notifStyle;
  int get score => _score;
  Color get accent => _accent;
  bool get onboarded => _onboarded;
  SpecterTab get tab => _tab;
  bool get autoInvest => _autoInvest;
  OverlayRequest get overlay => _overlay;

  /// Accent swatches offered in settings.
  static const List<Color> accentOptions = [
    SpecterColors.forest,
    SpecterColors.forestDeep,
    SpecterColors.sage,
    Color(0xFF4F7A5C),
  ];

  void _load() {
    _onboarded = _prefs.getBool('spectre_onboarded') ?? false;
    _score = _prefs.getInt('spectre_score') ?? 38;
    _autoInvest = _prefs.getBool('spectre_autoinvest') ?? true;
    _tone = ToneLevel.values.byNameOr(
        _prefs.getString('spectre_tone'), ToneLevel.spicy);
    _notifStyle = NotifStyle.values.byNameOr(
        _prefs.getString('spectre_notif'), NotifStyle.haunt);
    final accentHex = _prefs.getInt('spectre_accent');
    if (accentHex != null) _accent = Color(accentHex);
    final tabName = _prefs.getString('spectre_tab');
    _tab = SpecterTab.values.byNameOr(tabName, SpecterTab.home);
  }

  void setTone(ToneLevel value) {
    _tone = value;
    _prefs.setString('spectre_tone', value.name);
    notifyListeners();
  }

  void setNotifStyle(NotifStyle value) {
    _notifStyle = value;
    _prefs.setString('spectre_notif', value.name);
    notifyListeners();
  }

  void setScore(int value) {
    _score = value;
    _prefs.setInt('spectre_score', value);
    notifyListeners();
  }

  void setAccent(Color value) {
    _accent = value;
    _prefs.setInt('spectre_accent', value.toARGB32());
    notifyListeners();
  }

  void setOnboarded(bool value) {
    _onboarded = value;
    _prefs.setBool('spectre_onboarded', value);
    notifyListeners();
  }

  void setTab(SpecterTab value) {
    _tab = value;
    _prefs.setString('spectre_tab', value.name);
    notifyListeners();
  }

  void setAutoInvest(bool value) {
    _autoInvest = value;
    _prefs.setBool('spectre_autoinvest', value);
    notifyListeners();
  }

  void requestOverlay(OverlayRequest request) {
    _overlay = request;
    notifyListeners();
  }

  void clearOverlay() => requestOverlay(OverlayRequest.none);

  /// Restart onboarding from the top.
  void replayOnboarding() {
    _overlay = OverlayRequest.none;
    setOnboarded(false);
  }
}

extension _EnumByNameOr<T extends Enum> on List<T> {
  /// Like `byName`, but falls back instead of throwing on unknown values.
  T byNameOr(String? name, T fallback) {
    if (name == null) return fallback;
    for (final value in this) {
      if (value.name == name) return value;
    }
    return fallback;
  }
}
