import 'package:flutter_test/flutter_test.dart';

import '../util/community_review_compose_env.dart';

/// Usage: the field {'Headline'} shows {''}
///
/// The text field labelled [label] shows [text].
Future<void> theFieldShows(
  WidgetTester tester,
  String label,
  String text,
) async => expectFieldText(tester, label, text);
