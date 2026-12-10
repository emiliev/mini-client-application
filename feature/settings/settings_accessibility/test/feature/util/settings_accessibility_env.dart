import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_appearance/mc_appearance.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_fixtures_identity/mc_fixtures_identity.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';
import 'package:settings_accessibility/settings_accessibility.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockSettingsAccessibilityNavigator extends Mock
    implements SettingsAccessibilityNavigator {}

/// What the running test's navigator mock was asked, and what is waiting for
/// an answer.
class _Calls {
  final Map<String, int> counts = {};
  final List<Completer<bool>> pendingSignIns = [];
}

final Expando<MockSettingsAccessibilityNavigator> _navigators = Expando(
  'settings_accessibility navigator',
);
final Expando<_Calls> _callsOf = Expando('settings_accessibility calls');

_Calls get _calls => _callsOf[McTestSession.current] ??= _Calls();

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios.
MockSettingsAccessibilityNavigator settingsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockSettingsAccessibilityNavigator _newNavigator() {
  final navigator = MockSettingsAccessibilityNavigator();
  when(navigator.requestSignIn).thenAnswer((_) {
    _calls.counts['requestSignIn'] = requestsOf('requestSignIn') + 1;
    final answer = Completer<bool>();
    _calls.pendingSignIns.add(answer);
    return answer.future;
  });
  return navigator;
}

/// How many times the feature called the navigator's [method].
int requestsOf(String method) => _calls.counts[method] ?? 0;

/// The sign-ins the feature asked for and nobody answered yet, oldest first.
List<Completer<bool>> pendingSignIns() => _calls.pendingSignIns;

/// How many times the feature asked the app to sign in, in all.
int signInRequests() => requestsOf('requestSignIn');

/// The test root, once per test (unless an earlier step such as `I am
/// signed in as` made it).
Future<void> ensureSettingsContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
}

/// The flow as the app builds it, over the session's navigator mock.
Widget settingsFlowUnderTest() =>
    SettingsAccessibilityFlow(navigator: settingsNavigator());

/// The app-wide appearance the choices change (the root container's).
AppearanceSettings appearance() => diContainer<AppearanceSettings>();

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

/// The key of the page's scrolling body.
const choicesBodyKey = ValueKey<String>('settings_accessibility.body');

/// The fixture user with [email].
FixtureUser fixtureUser(String email) =>
    fixtureUsers.firstWhere((u) => u.email == email);

/// Signs [email] in through the real `AuthApi` of the test container
/// (inside `runAsync`: the session saves to a real file, F-0038).
Future<void> signIn(WidgetTester tester, String email) async {
  final user = fixtureUser(email);
  final result = await tester.runAsync(
    () => diContainer<AuthApi>().signIn(
      email: user.email,
      password: user.password,
    ),
  );
  expect(result?.getOrNull()?.id, user.id, reason: '$email signed in');
}

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`),
/// and by the package's other test files in their `setUpAll`.
void bddSetUpAll() {
  identityFixtureSets.forEach(McFixtureSets.register);
}
