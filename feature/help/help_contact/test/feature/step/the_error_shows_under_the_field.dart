import 'package:flutter_test/flutter_test.dart';

import '../util/help_contact_env.dart';

/// Usage: the error {'Enter a subject.'} shows under the field {'Subject'}
///
/// The text field labelled [label] shows [text] as its error (the
/// `McTextField`'s error slot, announced as a live region).
Future<void> theErrorShowsUnderTheField(
  WidgetTester tester,
  String text,
  String label,
) async => expectErrorUnder(tester, label, text);
