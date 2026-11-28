// Generated once from settings_home's step files by T-0077, then
// maintained by hand: the settings step templates. A template is a whole
// file with `<<name>>` placeholders: `<<usage>>` is the usage line, `<<doc>>`
// the doc lines under it (`doc` is their default text), `<<module>>`
// the package and `<<body_key>>` the env's key of the page body.

class StepT {
  const StepT(this.doc, this.file);

  final String doc;
  final String file;
}

const stepTemplates = <String, StepT>{
  'open': StepT(
    r'''The flow as the app builds it, over the test root, then the screen
settles.''',
    r'''import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> <<fn>>(WidgetTester tester) async {
  await ensureSettingsContainer();
  await initFlow(tester, settingsFlowUnderTest);
  await mcSettle(tester);
  expect(find.byKey(<<body_key>>), findsOneWidget);
}
''',
  ),
  'sign_in_fails': StepT(
    r'''The app's `requestSignIn()` throws (a broken sign-in): the pending
request completes with an error, and nobody signs in.''',
    r'''import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> signingInFails(WidgetTester tester) async {
  final pending = pendingSignIns();
  expect(pending, isNotEmpty, reason: 'the feature asked to sign in');
  pending.removeAt(0).completeError(StateError('the sign-in broke'));
  await mcSettle(tester);
}
''',
  ),
  'sign_in_cancel': StepT(
    r'''The user backs out of the app's sign-in: the pending request answers
false and nobody signs in.''',
    r'''import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> signingInIsCancelled(WidgetTester tester) async {
  final pending = pendingSignIns();
  expect(pending, isNotEmpty, reason: 'the feature asked to sign in');
  pending.removeAt(0).complete(false);
  await mcSettle(tester);
}
''',
  ),
  'sign_in_ok': StepT(
    r'''The app's side of `requestSignIn()`: the fixture user signs in through
the real `mc_api_auth` and `mc_session` (inside `runAsync`, F-0038), then
the pending request answers true. Fails when the feature is not waiting
for a sign-in.''',
    r'''import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> signingInSucceedsAs(WidgetTester tester, String email) async {
  final pending = pendingSignIns();
  expect(pending, isNotEmpty, reason: 'the feature asked to sign in');
  await signIn(tester, email);
  pending.removeAt(0).complete(true);
  await mcSettle(tester);
}
''',
  ),
  'signs_in_elsewhere': StepT(
    r'''Someone signs in without this screen asking (another screen of the app,
a user switch): the real `AuthApi` and session. The screen only hears of
it through the session.''',
    r'''import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> signsInElsewhere(WidgetTester tester, String email) async {
  await signIn(tester, email);
  await mcSettle(tester);
}
''',
  ),
  'session_ends': StepT(
    r'''The user signs out from another screen: the real `AuthApi.signOut`,
inside `runAsync` (the session clears a real file, F-0038).''',
    r'''import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> theSessionEndsElsewhere(WidgetTester tester) async {
  await tester.runAsync(() => diContainer<AuthApi>().signOut());
  await mcSettle(tester);
}
''',
  ),
  'asked_sign_in_time': StepT(
    r'''`requestSignIn()` was called exactly [count] times in all (0: never).''',
    r'''import 'package:flutter_test/flutter_test.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> theAppWasAskedToSignInTime(WidgetTester tester, int count) async {
  expect(signInRequests(), count);
}
''',
  ),
  'asked_sign_in_times': StepT(
    r'''`requestSignIn()` was called exactly [count] times in all (0: never).''',
    r'''import 'package:flutter_test/flutter_test.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> theAppWasAskedToSignInTimes(WidgetTester tester, int count) async {
  expect(signInRequests(), count);
}
''',
  ),
  'scroll_through': StepT(
    r'''Scrolls the settings to their end and back, so every row is built and
laid out (a lazy list builds only what is near the screen).''',
    r'''import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../util/<<module>>_env.dart';

/// Usage: <<usage>>
///
<<doc>>
Future<void> iScrollThroughTheSettings(WidgetTester tester) async {
  final scrollable = find
      .descendant(
        of: find.byKey(<<body_key>>),
        matching: find.byType(Scrollable),
      )
      .first;
  final position = tester.state<ScrollableState>(scrollable).position;
  while (position.pixels < position.maxScrollExtent) {
    position.jumpTo(
      (position.pixels + 200).clamp(0, position.maxScrollExtent).toDouble(),
    );
    await tester.pump();
  }
  position.jumpTo(0);
  await tester.pump();
}
''',
  ),
};
