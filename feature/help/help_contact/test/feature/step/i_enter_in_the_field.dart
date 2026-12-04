import 'package:flutter_test/flutter_test.dart';

import '../util/help_contact_env.dart';

/// Usage: I enter {'My downloads stopped'} in the field {'Subject'}
///
/// Replaces the text of the field found by its [label], in any locale, then
/// moves the focus away so the field reports it was touched.
Future<void> iEnterInTheField(
  WidgetTester tester,
  String text,
  String label,
) async => enterText(tester, label, text);
