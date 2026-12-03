import 'package:flutter_test/flutter_test.dart';

import '../util/comics_filter_picker_env.dart';

/// Usage: the field {'Filter name'} shows {''}
///
/// The text field labelled [label] shows [text].
Future<void> theFieldShows(
  WidgetTester tester,
  String label,
  String text,
) async => expectFieldText(tester, label, text);
