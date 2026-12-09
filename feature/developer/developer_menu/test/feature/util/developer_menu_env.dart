import 'package:developer_menu/developer_menu.dart';
import 'package:flutter/material.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockDeveloperMenuNavigator extends Mock
    implements DeveloperMenuNavigator {}

/// What the running test's navigator mock was asked, and what is waiting for
/// an answer.
class _Calls {
  final Map<String, int> counts = {};
}

final Expando<MockDeveloperMenuNavigator> _navigators = Expando(
  'developer_menu navigator',
);
final Expando<_Calls> _callsOf = Expando('developer_menu calls');

_Calls get _calls => _callsOf[McTestSession.current] ??= _Calls();

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios.
MockDeveloperMenuNavigator settingsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockDeveloperMenuNavigator _newNavigator() {
  final navigator = MockDeveloperMenuNavigator();
  when(() => navigator.openLatency()).thenAnswer((_) {
    _calls.counts['openLatency'] = requestsOf('openLatency') + 1;
  });
  when(() => navigator.openFailures()).thenAnswer((_) {
    _calls.counts['openFailures'] = requestsOf('openFailures') + 1;
  });
  when(() => navigator.openScenarios()).thenAnswer((_) {
    _calls.counts['openScenarios'] = requestsOf('openScenarios') + 1;
  });
  return navigator;
}

/// How many times the feature called the navigator's [method].
int requestsOf(String method) => _calls.counts[method] ?? 0;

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
    DeveloperMenuFlow(navigator: settingsNavigator());

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

/// The key of the page's scrolling body.
const indexBodyKey = ValueKey<String>('developer_menu.body');

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`),
/// and by the package's other test files in their `setUpAll`.
void bddSetUpAll() {}
