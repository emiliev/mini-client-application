// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:help_center/help_center.dart';
import 'package:mocktail/mocktail.dart';

import '../util/help_center_env.dart';

/// Usage: the app was asked to open topic {'Reader limits'}
///
/// The navigator contract: `openTopic` with [title]'s id (from the fixture
/// cast), exactly once, and nothing else.
Future<void> theAppWasAskedToOpenTopic(
  WidgetTester tester,
  String title,
) async {
  final navigator = searchNavigator();
  verify(
    () => navigator.openTopic(TopicId(topicTitled(title).id)),
  ).called(1);
  verifyNoMoreInteractions(navigator);
}
