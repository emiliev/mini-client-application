import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_feature_flow/testing.dart';
import 'package:mc_fixtures_commerce/mc_fixtures_commerce.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mocktail/mocktail.dart';
import 'package:store_promotions/store_promotions.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockStorePromotionsNavigator extends Mock
    implements StorePromotionsNavigator {}

final Expando<MockStorePromotionsNavigator> _navigators = Expando(
  'store_promotions navigator',
);
final Expando<double> _scrollOffsets = Expando('store_promotions scroll');

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
MockStorePromotionsNavigator promotionsNavigator() =>
    _navigators[McTestSession.current] ??= MockStorePromotionsNavigator();

/// Where a step left the grid's scroll position, for a later step to compare.
double? rememberedScrollOffset() => _scrollOffsets[McTestSession.current];

void rememberScrollOffset(double pixels) =>
    _scrollOffsets[McTestSession.current] = pixels;

/// The feature's string keys (plan 05 §3.5: steps find by key, never by type
/// of a feature widget).
const promotionsGridKey = ValueKey<String>('store_promotions.grid');
const promotionPreviewTitleKey = ValueKey<String>(
  'store_promotions.preview.title',
);
const promotionPreviewArtKey = ValueKey<String>('store_promotions.preview.art');

/// What the flow state selects, as the tests see it.
typedef FlowStateView = ({
  ({PromotionId id, String name})? preview,
});

/// The flow's current state, through `mc_feature_flow`'s public test hook.
/// The state type is package-private (R4; R7 keeps `src/` out of BDD tests),
/// so the hook is asked for `dynamic`.
FlowStateView promotionsFlowState(WidgetTester tester) {
  final grid = find.byKey(promotionsGridKey, skipOffstage: false);
  expect(grid, findsOneWidget, reason: 'the store_promotions flow is open');
  final dynamic state = flowStateOf<dynamic>(tester.element(grid));
  final dynamic preview = state.preview;
  return (
    preview: preview == null
        ? null
        : (id: preview.id as PromotionId, name: preview.name as String),
  );
}

/// The grid's own scrollable.
Finder promotionsScrollable() => find.descendant(
  of: find.byKey(promotionsGridKey),
  matching: find.byType(Scrollable),
);

ScrollPosition promotionsScrollPosition(WidgetTester tester) =>
    tester.state<ScrollableState>(promotionsScrollable()).position;

/// How many promotions the grid holds (built or not): its child count.
int promotionsShown(WidgetTester tester) {
  final grid = tester.widget<SliverGrid>(
    find.descendant(
      of: find.byKey(promotionsGridKey),
      matching: find.byType(SliverGrid),
    ),
  );
  return (grid.delegate as SliverChildBuilderDelegate).childCount!;
}

/// Test-facing facts come from the fixture package, never from feature code:
/// the default set's records, in list order.
final List<PromotionRecord> defaultPromotions = promotionRecords;

PromotionRecord promotionNamed(String name) =>
    defaultPromotions.firstWhere((r) => r.name == name);

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget promotionsTestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget storePromotionsFlowUnderTest() =>
    StorePromotionsFlow(navigator: promotionsNavigator());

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
  commerceFixtureSets.forEach(McFixtureSets.register);
}
