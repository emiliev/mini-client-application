// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notifications_inbox/notifications_inbox.dart';

import '../util/notifications_inbox_env.dart';

/// Usage: the app was asked to open alert {'Club news in your shelf'}
///
/// The navigator contract: `openAlert` with [headline]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenAlert(
  WidgetTester tester,
  String headline,
) async {
  final navigator = alertsNavigator();
  final id = AlertId(alertHeadlined(headline).id);
  verify(() => navigator.openAlert(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
