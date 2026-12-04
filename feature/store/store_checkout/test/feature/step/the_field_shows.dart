import 'package:flutter_test/flutter_test.dart';

import '../util/store_checkout_env.dart';

/// Usage: the field {'Order reference'} shows {''}
///
/// The text field labelled [label] shows [text].
Future<void> theFieldShows(
  WidgetTester tester,
  String label,
  String text,
) async => expectFieldText(tester, label, text);
