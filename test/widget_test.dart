// Widget tests covering the onboarding gate, tab navigation, and the shame
// overlay. The mascot floats forever, so we advance time with fixed pumps
// rather than `pumpAndSettle` (which would never complete).

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:specter/app.dart';
import 'package:specter/state/app_state.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final store = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => AppState(store),
      child: const SpecterApp(),
    ),
  );
  await _settle(tester);
}

/// Advance past the entrance transitions without waiting on the float loop.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 700));
}

void main() {
  testWidgets('boots into onboarding with Specter introducing itself',
      (tester) async {
    await _pumpApp(tester);

    expect(find.text('SPECTER'), findsOneWidget);
    expect(find.text('Let the haunting begin'), findsOneWidget);
  });

  testWidgets('signed-in shell renders every tab', (tester) async {
    await _pumpApp(tester, prefs: {'spectre_onboarded': true});

    expect(find.text('Good morning.'), findsOneWidget);

    for (final (tabLabel, screenTitle) in const [
      ('Feed', 'The Feed'),
      ('Redeem', 'Portfolio'),
      ('Streaks', 'Streaks'),
    ]) {
      await tester.tap(find.text(tabLabel));
      await _settle(tester);
      expect(find.text(screenTitle), findsWidgets);
    }
  });

  testWidgets('tapping a haunting opens the shame overlay', (tester) async {
    await _pumpApp(tester, prefs: {'spectre_onboarded': true});

    final haunting = find.text('Blue Bottle Coffee');
    await tester.ensureVisible(haunting);
    await _settle(tester);
    await tester.tap(haunting);
    await _settle(tester);

    expect(find.text('SPECTER IS WATCHING'), findsOneWidget);
    expect(find.textContaining('Invest'), findsWidgets);
  });
}
