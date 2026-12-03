import 'package:flutter_test/flutter_test.dart';

import '../util/teams_builder_env.dart';

/// Usage: the field {'Team name'} shows {''}
///
/// The text field labelled [label] shows [text].
Future<void> theFieldShows(
  WidgetTester tester,
  String label,
  String text,
) async => expectFieldText(tester, label, text);
