import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_event_bus/mc_event_bus.dart';
import 'package:mc_fixtures_identity/mc_fixtures_identity.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_fixtures_platform/mc_fixtures_platform.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';
import 'package:system_status/system_status.dart';

class MockSystemStatusNavigator extends Mock implements SystemStatusNavigator {}

final Expando<MockSystemStatusNavigator> _navigators = Expando(
  'system_status navigator',
);
final Expando<List<Completer<bool>>> _signIns = Expando(
  'system_status sign-ins',
);
final Expando<List<DataChanged>> _changes = Expando('system_status changes');

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub;
/// `requestSignIn` answers with a pending future that a later step settles
/// (`signing in succeeds as` / `signing in is cancelled`), so a scenario can
/// look at the page while the feature waits for the app.
MockSystemStatusNavigator servicesNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockSystemStatusNavigator _newNavigator() {
  final navigator = MockSystemStatusNavigator();
  when(navigator.requestSignIn).thenAnswer((_) {
    final answer = Completer<bool>();
    pendingSignIns().add(answer);
    return answer.future;
  });
  return navigator;
}

/// The sign-ins the feature asked for and nobody answered yet, oldest first.
List<Completer<bool>> pendingSignIns() =>
    _signIns[McTestSession.current] ??= [];

/// Every `DataChanged` published on the bus since the service opened.
List<DataChanged> announcedChanges() => _changes[McTestSession.current] ??= [];

final Expando<bool> _observed = Expando('system_status observers');

/// The test root, once per test: the production-shaped container (unless an
/// earlier step such as `I am signed in as` made it), plus a listener on the
/// bus. Called by `I open service`.
Future<void> ensureServicesContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
  if (_observed[session] ?? false) {
    return;
  }
  _observed[session] = true;
  final changes = announcedChanges();
  final subscription = diContainer<EventBus>().on<DataChanged>().listen(
    changes.add,
  );
  addTearDown(subscription.cancel);
}

/// The feature's string keys (plan 05 §3.5: steps find by key, never by type
/// of a feature widget).
const serviceDetailsBodyKey = ValueKey<String>('system_status.body');
const serviceFactsKey = ValueKey<String>('system_status.facts');
const favouriteErrorKey = ValueKey<String>('system_status.favourite.error');

/// The key of page [n] in `I open service {id} on two pages` (a test host
/// key, not a feature key).
ValueKey<String> servicePageKey(int n) =>
    ValueKey<String>('test.service.page.$n');

/// The details page's own scrollable.
Finder serviceBodyScrollable() => find.descendant(
  of: find.byKey(serviceDetailsBodyKey),
  matching: find.byType(Scrollable),
);

/// Drags the details page until [finder] is on screen.
Future<void> scrollServiceUntilVisible(
  WidgetTester tester,
  Finder finder,
) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: serviceBodyScrollable().first,
  );
  await mcSettle(tester);
}

/// Scrolls [target] into view, then taps it [times] times, [between] of fake
/// time apart (zero: within one frame), then settles.
Future<void> tapServiceTarget(
  WidgetTester tester,
  Finder target, {
  int times = 1,
  Duration between = Duration.zero,
}) async {
  await scrollServiceUntilVisible(tester, target);
  expect(target.hitTestable(), findsOneWidget, reason: 'one tappable target');
  for (var i = 0; i < times; i++) {
    if (i > 0 && between > Duration.zero) {
      await tester.pump(between);
    }
    await tester.tap(target.hitTestable());
  }
  await mcSettle(tester);
}

/// The fixture user with [email].
FixtureUser fixtureUser(String email) =>
    fixtureUsers.firstWhere((u) => u.email == email);

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget servicesTestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget systemStatusFlowUnderTest(int id) =>
    SystemStatusFlow(navigator: servicesNavigator(), serviceId: ServiceId(id));

/// Text with its non-breaking and narrow spaces as plain ones: intl puts
/// them between a German amount and its currency sign.
String plainSpaces(String text) => text.replaceAll(RegExp('[  ]'), ' ');

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  platformFixtureSets.forEach(McFixtureSets.register);
  identityFixtureSets.forEach(McFixtureSets.register);
}
