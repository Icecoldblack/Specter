import 'package:intl/intl.dart';

/// Formats a dollar amount the way the prototype's `money()` helper did:
/// `$8.00`, `$11,240`, with grouped thousands and a fixed number of decimals.
String money(num value, {int decimals = 2}) {
  return NumberFormat.currency(
    locale: 'en_US',
    symbol: r'$',
    decimalDigits: decimals,
  ).format(value);
}
