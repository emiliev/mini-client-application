import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_home_env.dart';

/// Usage: the app was asked to open article {450000} {1} times
///
/// `openArticle` was called exactly [count] times in all with that
/// article, and with no other article.
Future<void> theAppWasAskedToOpenArticleTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('article '));
  expect(calls, List.filled(count, 'article $id'), reason: 'articles opened');
}
