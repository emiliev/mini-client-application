import 'package:flutter_test/flutter_test.dart';

import '../util/community_review_compose_env.dart';

/// Usage: the session ends elsewhere
///
/// The user signs out from another screen: the real `AuthApi.signOut`,
/// inside `runAsync` (the session clears a real file, F-0038).
Future<void> theSessionEndsElsewhere(WidgetTester tester) async =>
    endSessionElsewhere(tester);
