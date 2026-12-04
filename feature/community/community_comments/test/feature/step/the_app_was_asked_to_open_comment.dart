// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/community_comments.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/community_comments_env.dart';

/// Usage: the app was asked to open comment {'Called that panel'}
///
/// The navigator contract: `openComment` with [line]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenComment(
  WidgetTester tester,
  String line,
) async {
  final navigator = commentsNavigator();
  final id = CommentId(commentLined(line).id);
  verify(() => navigator.openComment(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
