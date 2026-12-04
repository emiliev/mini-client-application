// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_comments_env.dart';

/// Usage: the comments list shows {40} comments
///
/// The grid's item count: every loaded comment, on screen or not.
Future<void> theCommentsListShowsComments(
  WidgetTester tester,
  int count,
) async => expect(commentsShown(tester), count);
