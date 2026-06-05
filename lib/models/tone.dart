/// How hard Specter is allowed to hit. The prototype called this "shame
/// sensitivity"; every line of copy has a variant per level.
enum ToneLevel {
  mild('Gentle Nudge', 'Gentle'),
  spicy('Sarcastic', 'Sarcastic'),
  brutal('Brutal', 'Brutal');

  const ToneLevel(this.longLabel, this.label);

  /// Short label used in settings (`Gentle` / `Sarcastic` / `Brutal`).
  final String label;

  /// Fuller label used during onboarding (`Gentle Nudge`, …).
  final String longLabel;
}

/// The lock-screen / overlay notification treatment.
enum NotifStyle {
  minimal('Minimal'),
  haunt('Haunt'),
  receipt('Receipt'),
  tabloid('Tabloid');

  const NotifStyle(this.label);

  final String label;
}
