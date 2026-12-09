import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:locations_list/locations_list.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_feature_flow/testing.dart';
import 'package:mc_fixtures_characters/mc_fixtures_characters.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockLocationsListNavigator extends Mock
    implements LocationsListNavigator {}

final Expando<MockLocationsListNavigator> _navigators = Expando(
  'locations_list navigator',
);
final Expando<double> _scrollOffsets = Expando('locations_list scroll');

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
MockLocationsListNavigator locationsNavigator() =>
    _navigators[McTestSession.current] ??= MockLocationsListNavigator();

/// Where a step left the grid's scroll position, for a later step to compare.
double? rememberedScrollOffset() => _scrollOffsets[McTestSession.current];

void rememberScrollOffset(double pixels) =>
    _scrollOffsets[McTestSession.current] = pixels;

/// The feature's string keys (plan 05 §3.5: steps find by key, never by type
/// of a feature widget).
const locationsGridKey = ValueKey<String>('locations_list.grid');
const locationPreviewTitleKey = ValueKey<String>(
  'locations_list.preview.title',
);
const locationPreviewArtKey = ValueKey<String>('locations_list.preview.art');

/// What the flow state selects, as the tests see it.
typedef FlowStateView = ({
  ({LocationId id, String name})? preview,
});

/// The flow's current state, through `mc_feature_flow`'s public test hook.
/// The state type is package-private (R4; R7 keeps `src/` out of BDD tests),
/// so the hook is asked for `dynamic`.
FlowStateView locationsFlowState(WidgetTester tester) {
  final grid = find.byKey(locationsGridKey, skipOffstage: false);
  expect(grid, findsOneWidget, reason: 'the locations_list flow is open');
  final dynamic state = flowStateOf<dynamic>(tester.element(grid));
  final dynamic preview = state.preview;
  return (
    preview: preview == null
        ? null
        : (id: preview.id as LocationId, name: preview.name as String),
  );
}

/// The grid's own scrollable.
Finder locationsScrollable() => find.descendant(
  of: find.byKey(locationsGridKey),
  matching: find.byType(Scrollable),
);

ScrollPosition locationsScrollPosition(WidgetTester tester) =>
    tester.state<ScrollableState>(locationsScrollable()).position;

/// How many locations the grid holds (built or not): its child count.
int locationsShown(WidgetTester tester) {
  final grid = tester.widget<SliverGrid>(
    find.descendant(
      of: find.byKey(locationsGridKey),
      matching: find.byType(SliverGrid),
    ),
  );
  return (grid.delegate as SliverChildBuilderDelegate).childCount!;
}

/// Test-facing facts come from the fixture package, never from feature code:
/// the default set's records, in list order.
final List<LocationRecord> defaultLocations = locationRecords;

LocationRecord locationNamed(String name) =>
    defaultLocations.firstWhere((r) => r.name == name);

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
Widget locationsListFlowUnderTest() =>
    LocationsListFlow(navigator: locationsNavigator());

/// The art [image] is drawn from: the bundled asset of its fixture path.
AssetImage bundledArtFor(ApiImage image) {
  final resolved = const BundledImageResolver().resolve(image);
  return switch (resolved) {
    AssetResolvedImage(:final key, :final package) => AssetImage(
      key,
      package: package,
    ),
    NetworkResolvedImage() => throw StateError('not bundled: $image'),
  };
}

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  charactersFixtureSets.forEach(McFixtureSets.register);
}
