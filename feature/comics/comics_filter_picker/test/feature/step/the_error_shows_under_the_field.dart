import 'package:flutter_test/flutter_test.dart';

import '../util/comics_filter_picker_env.dart';

/// Usage: the error {'Enter a filter name.'} shows under the field {'Filter name'}
///
/// The text field labelled [label] shows [text] as its error (the
/// `McTextField`'s error slot, announced as a live region).
Future<void> theErrorShowsUnderTheField(
  WidgetTester tester,
  String text,
  String label,
) async => expectErrorUnder(tester, label, text);
