import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:locations_details/locations_details.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_event_bus/mc_event_bus.dart';
import 'package:mc_fixtures_characters/mc_fixtures_characters.dart';
import 'package:mc_fixtures_identity/mc_fixtures_identity.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';

class MockLocationsDetailsNavigator extends Mock
    implements LocationsDetailsNavigator {}

final Expando<MockLocationsDetailsNavigator> _navigators = Expando(
  'locations_details navigator',
);
final Expando<List<Completer<bool>>> _signIns = Expando(
  'locations_details sign-ins',
);
final Expando<List<DataChanged>> _changes = Expando(
  'locations_details changes',
);

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub;
/// `requestSignIn` answers with a pending future that a later step settles
/// (`signing in succeeds as` / `signing in is cancelled`), so a scenario can
/// look at the page while the feature waits for the app.
MockLocationsDetailsNavigator locationsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockLocationsDetailsNavigator _newNavigator() {
  final navigator = MockLocationsDetailsNavigator();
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

/// Every `DataChanged` published on the bus since the location opened.
List<DataChanged> announcedChanges() => _changes[McTestSession.current] ??= [];

final Expando<bool> _observed = Expando('locations_details observers');

/// The test root, once per test: the production-shaped container (unless an
/// earlier step such as `I am signed in as` made it), plus a listener on the
/// bus. Called by `I open location`.
Future<void> ensureLocationsContainer() async {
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
const locationDetailsBodyKey = ValueKey<String>('locations_details.body');
const locationFactsKey = ValueKey<String>('locations_details.facts');
const favouriteErrorKey = ValueKey<String>('locations_details.favourite.error');

/// The key of page [n] in `I open location {id} on two pages` (a test host
/// key, not a feature key).
ValueKey<String> locationPageKey(int n) =>
    ValueKey<String>('test.location.page.$n');

/// The details page's own scrollable.
Finder locationBodyScrollable() => find.descendant(
  of: find.byKey(locationDetailsBodyKey),
  matching: find.byType(Scrollable),
);

/// Drags the details page until [finder] is on screen.
Future<void> scrollLocationUntilVisible(
  WidgetTester tester,
  Finder finder,
) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: locationBodyScrollable().first,
  );
  await mcSettle(tester);
}

/// Scrolls [target] into view, then taps it [times] times, [between] of fake
/// time apart (zero: within one frame), then settles.
Future<void> tapLocationTarget(
  WidgetTester tester,
  Finder target, {
  int times = 1,
  Duration between = Duration.zero,
}) async {
  await scrollLocationUntilVisible(tester, target);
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
Widget locationsTestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget locationsDetailsFlowUnderTest(int id) => LocationsDetailsFlow(
  navigator: locationsNavigator(),
  locationId: LocationId(id),
);

/// Text with its non-breaking and narrow spaces as plain ones: intl puts
/// them between a German amount and its currency sign.
String plainSpaces(String text) => text.replaceAll(RegExp('[  ]'), ' ');

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  charactersFixtureSets.forEach(McFixtureSets.register);
  identityFixtureSets.forEach(McFixtureSets.register);
}
