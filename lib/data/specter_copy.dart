import '../models/tone.dart';
import '../models/transaction.dart';
import '../widgets/ghost.dart';

/// Specter's voice — the copy/data bank ported from the prototype's
/// `chrome.jsx`. This is where the app's personality lives.

/// The judged spending feed. Six crimes, one act of decency.
const List<Transaction> kTransactions = [
  Transaction(
    id: 't1',
    merchant: 'Blue Bottle Coffee',
    category: 'Coffee',
    amount: 8.0,
    time: 'Today · 8:14 AM',
    future: 11240,
    mood: GhostMood.smug,
    commentary: {
      ToneLevel.mild:
          'Another \$8 latte. That’s a small espresso-shaped hole in your future.',
      ToneLevel.spicy:
          '\$8 for warm bean water. Compounded, that’s a vacation you’ll never take.',
      ToneLevel.brutal:
          'EIGHT DOLLARS. For coffee. That’s \$11,240 by retirement. Stay broke, then.',
    },
  ),
  Transaction(
    id: 't2',
    merchant: 'Uber Eats',
    category: 'Delivery',
    amount: 34.2,
    time: 'Today · 12:46 PM',
    future: 19880,
    mood: GhostMood.disappointed,
    commentary: {
      ToneLevel.mild:
          '\$34 to avoid a 9-minute walk. We’ll allow it. Once.',
      ToneLevel.spicy:
          '\$34 delivery on a \$12 burrito. The fees are eating better than you.',
      ToneLevel.brutal:
          'You paid \$22 in fees to be lazy. That’s not a meal, that’s a confession.',
    },
  ),
  Transaction(
    id: 't3',
    merchant: 'Steam',
    category: 'Games',
    amount: 59.99,
    time: 'Yesterday · 9:02 PM',
    future: 26110,
    mood: GhostMood.furious,
    commentary: {
      ToneLevel.mild:
          'A new game. You still haven’t finished the last four.',
      ToneLevel.spicy:
          '\$60 for a game you’ll play for 3 hours. Your backlog is a graveyard.',
      ToneLevel.brutal:
          'SIXTY DOLLARS to ignore your real life. Invest it or admit you’re running from something.',
    },
  ),
  Transaction(
    id: 't4',
    merchant: 'Amazon',
    category: 'Impulse',
    amount: 23.99,
    time: 'Yesterday · 1:30 PM',
    future: 9520,
    mood: GhostMood.smug,
    commentary: {
      ToneLevel.mild:
          'A 1-click impulse. Did you need it, or did the button need you?',
      ToneLevel.spicy:
          'Bought at 1:30pm on a Tuesday. That’s a boredom purchase and we both know it.',
      ToneLevel.brutal:
          'You can’t even remember what this was, can you. Neither can your savings.',
    },
  ),
  Transaction(
    id: 't5',
    merchant: 'DoorDash',
    category: 'Delivery',
    amount: 41.1,
    time: 'Mon · 7:51 PM',
    future: 23900,
    mood: GhostMood.disappointed,
    commentary: {
      ToneLevel.mild: 'Friday treat? It’s Monday. There is no occasion.',
      ToneLevel.spicy:
          '\$41. You have a kitchen. I’ve seen it. It works.',
      ToneLevel.brutal:
          'Forty-one dollars to not cook. Your stove is filing a missing persons report.',
    },
  ),
  Transaction(
    id: 't6',
    merchant: 'Nike',
    category: 'Shopping',
    amount: 145.0,
    time: 'Sun · 3:12 PM',
    future: 63200,
    mood: GhostMood.furious,
    commentary: {
      ToneLevel.mild: 'New sneakers. You have seven pairs. I counted.',
      ToneLevel.spicy:
          '\$145 shoes won’t make you run. Only running makes you run. Same with money.',
      ToneLevel.brutal:
          'ONE HUNDRED FORTY-FIVE DOLLARS. That’s \$63k gone so your feet can feel briefly seen.',
    },
  ),
  Transaction(
    id: 't7',
    merchant: 'Whole Foods',
    category: 'Groceries',
    amount: 62.40,
    time: 'Sun · 11:05 AM',
    future: 0,
    mood: GhostMood.proud,
    good: true,
    commentary: {
      ToneLevel.mild:
          'Groceries. Cooking at home. Look at you being an adult.',
      ToneLevel.spicy:
          'Fine. Groceries. I’ll allow this one without comment. Almost.',
      ToneLevel.brutal:
          'Acceptable. Don’t let it go to your head. You’re one latte from relapse.',
    },
  ),
];

/// The first crime — used by "trigger a shame moment" shortcuts.
Transaction get kFirstSin => kTransactions.firstWhere((t) => !t.good);

class Verdict {
  const Verdict(this.line, this.sub);
  final String line;
  final String sub;
}

/// Home dashboard headline + subhead, by tone.
Verdict homeVerdict(ToneLevel tone) {
  return switch (tone) {
    ToneLevel.mild => const Verdict(
      'Not bad. But "not bad" never retired early.',
      'You left a little on the table this week.',
    ),
    ToneLevel.spicy => const Verdict(
      'Mediocre. I’ve seen houseplants budget better.',
      'Your future self just sighed audibly.',
    ),
    ToneLevel.brutal => const Verdict(
      'Pathetic. You’re funding everyone’s retirement but yours.',
      'Every dollar you waste is a dollar that votes against you.',
    ),
  };
}

/// Portfolio praise line, by tone.
String investPraise(ToneLevel tone) {
  return switch (tone) {
    ToneLevel.mild => 'See? You can be trusted. Occasionally.',
    ToneLevel.spicy => 'Look at you, acting like someone with a future.',
    ToneLevel.brutal => 'Finally. The bare minimum. But I’ll allow a nod.',
  };
}

/// Streaks taunt line, by tone.
String streakTaunt(ToneLevel tone) {
  return switch (tone) {
    ToneLevel.mild =>
      'Twelve days. A respectable little streak. Don’t get cocky.',
    ToneLevel.spicy =>
      'Twelve days clean. I almost don’t recognize you. Almost.',
    ToneLevel.brutal =>
      'Twelve days. One latte and we’re back to zero. No pressure.',
  };
}
