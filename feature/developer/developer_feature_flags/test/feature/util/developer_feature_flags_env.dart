import 'package:developer_feature_flags/developer_feature_flags.dart';
import 'package:flutter/material.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockDeveloperFeatureFlagsNavigator extends Mock
    implements DeveloperFeatureFlagsNavigator {}

/// What the running test's navigator mock was asked, and what is waiting for
/// an answer.
class _Calls {
  final Map<String, int> counts = {};
}

final Expando<MockDeveloperFeatureFlagsNavigator> _navigators = Expando(
  'developer_feature_flags navigator',
);
final Expando<_Calls> _callsOf = Expando('developer_feature_flags calls');

_Calls get _calls => _callsOf[McTestSession.current] ??= _Calls();

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios.
MockDeveloperFeatureFlagsNavigator settingsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockDeveloperFeatureFlagsNavigator _newNavigator() {
  final navigator = MockDeveloperFeatureFlagsNavigator();
  when(() => navigator.openRemote()).thenAnswer((_) {
    _calls.counts['openRemote'] = requestsOf('openRemote') + 1;
  });
  when(() => navigator.openOverrides()).thenAnswer((_) {
    _calls.counts['openOverrides'] = requestsOf('openOverrides') + 1;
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
    DeveloperFeatureFlagsFlow(navigator: settingsNavigator());

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

/// The key of the page's scrolling body.
const indexBodyKey = ValueKey<String>('developer_feature_flags.body');

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`),
/// and by the package's other test files in their `setUpAll`.
void bddSetUpAll() {}
