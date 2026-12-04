import 'package:flutter_test/flutter_test.dart';

import '../util/help_contact_env.dart';

/// Usage: the field {'Subject'} shows {''}
///
/// The text field labelled [label] shows [text].
Future<void> theFieldShows(
  WidgetTester tester,
  String label,
  String text,
) async => expectFieldText(tester, label, text);
