import 'package:flutter_test/flutter_test.dart';

import '../util/store_checkout_env.dart';

/// Usage: I enter {'Gift for Ada'} in the field {'Order reference'}
///
/// Replaces the text of the field found by its [label], in any locale, then
/// moves the focus away so the field reports it was touched.
Future<void> iEnterInTheField(
  WidgetTester tester,
  String text,
  String label,
) async => enterText(tester, label, text);
