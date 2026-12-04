import 'package:flutter_test/flutter_test.dart';

import '../util/store_checkout_env.dart';

/// Usage: the error {'Enter a order reference.'} shows under the field {'Order reference'}
///
/// The text field labelled [label] shows [text] as its error (the
/// `McTextField`'s error slot, announced as a live region).
Future<void> theErrorShowsUnderTheField(
  WidgetTester tester,
  String text,
  String label,
) async => expectErrorUnder(tester, label, text);
