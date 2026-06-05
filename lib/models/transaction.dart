import '../widgets/ghost.dart';
import 'tone.dart';

/// A single judged transaction. [say] holds Specter's commentary at each tone
/// level; [future] is the (theatrical) 30-year value at 7% if invested instead.
class Transaction {
  const Transaction({
    required this.id,
    required this.merchant,
    required this.category,
    required this.amount,
    required this.time,
    required this.future,
    required this.mood,
    required Map<ToneLevel, String> commentary,
    this.good = false,
  }) : _commentary = commentary;

  final String id;
  final String merchant;
  final String category;
  final double amount;
  final String time;
  final double future;
  final GhostMood mood;

  /// A rare act of financial decency (groceries, etc.) — softens the styling.
  final bool good;

  final Map<ToneLevel, String> _commentary;

  /// Specter's verdict at the given [tone].
  String say(ToneLevel tone) => _commentary[tone]!;
}
