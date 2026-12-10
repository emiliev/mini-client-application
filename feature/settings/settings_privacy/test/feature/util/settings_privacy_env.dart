import 'package:flutter/material.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';
import 'package:settings_privacy/settings_privacy.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockSettingsPrivacyNavigator extends Mock
    implements SettingsPrivacyNavigator {}

/// What the running test's navigator mock was asked, and what is waiting for
/// an answer.
class _Calls {
  final Map<String, int> counts = {};
}

final Expando<MockSettingsPrivacyNavigator> _navigators = Expando(
  'settings_privacy navigator',
);
final Expando<_Calls> _callsOf = Expando('settings_privacy calls');

_Calls get _calls => _callsOf[McTestSession.current] ??= _Calls();

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios.
MockSettingsPrivacyNavigator settingsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockSettingsPrivacyNavigator _newNavigator() {
  final navigator = MockSettingsPrivacyNavigator();
  when(() => navigator.openConsent()).thenAnswer((_) {
    _calls.counts['openConsent'] = requestsOf('openConsent') + 1;
  });
  when(() => navigator.openExport()).thenAnswer((_) {
    _calls.counts['openExport'] = requestsOf('openExport') + 1;
  });
  when(() => navigator.openDeletion()).thenAnswer((_) {
    _calls.counts['openDeletion'] = requestsOf('openDeletion') + 1;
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
    SettingsPrivacyFlow(navigator: settingsNavigator());

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

/// The key of the page's scrolling body.
const indexBodyKey = ValueKey<String>('settings_privacy.body');

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`),
/// and by the package's other test files in their `setUpAll`.
void bddSetUpAll() {}
