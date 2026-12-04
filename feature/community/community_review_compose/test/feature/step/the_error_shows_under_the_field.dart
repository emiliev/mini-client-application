import 'package:flutter_test/flutter_test.dart';

import '../util/community_review_compose_env.dart';

/// Usage: the error {'Enter a headline.'} shows under the field {'Headline'}
///
/// The text field labelled [label] shows [text] as its error (the
/// `McTextField`'s error slot, announced as a live region).
Future<void> theErrorShowsUnderTheField(
  WidgetTester tester,
  String text,
  String label,
) async => expectErrorUnder(tester, label, text);
