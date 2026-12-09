import 'package:community_reviews/community_reviews.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_feature_flow/testing.dart';
import 'package:mc_fixtures_community/mc_fixtures_community.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockCommunityReviewsNavigator extends Mock
    implements CommunityReviewsNavigator {}

final Expando<MockCommunityReviewsNavigator> _navigators = Expando(
  'community_reviews navigator',
);
final Expando<double> _scrollOffsets = Expando('community_reviews scroll');

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
MockCommunityReviewsNavigator reviewsNavigator() =>
    _navigators[McTestSession.current] ??= MockCommunityReviewsNavigator();

/// Where a step left the grid's scroll position, for a later step to compare.
double? rememberedScrollOffset() => _scrollOffsets[McTestSession.current];

void rememberScrollOffset(double pixels) =>
    _scrollOffsets[McTestSession.current] = pixels;

/// The feature's string keys (plan 05 §3.5: steps find by key, never by type
/// of a feature widget).
const reviewsGridKey = ValueKey<String>('community_reviews.grid');
const reviewPreviewTitleKey = ValueKey<String>(
  'community_reviews.preview.title',
);
const reviewPreviewArtKey = ValueKey<String>('community_reviews.preview.art');

/// What the flow state selects, as the tests see it.
typedef FlowStateView = ({
  ({ReviewId id, String headline})? preview,
});

/// The flow's current state, through `mc_feature_flow`'s public test hook.
/// The state type is package-private (R4; R7 keeps `src/` out of BDD tests),
/// so the hook is asked for `dynamic`.
FlowStateView reviewsFlowState(WidgetTester tester) {
  final grid = find.byKey(reviewsGridKey, skipOffstage: false);
  expect(grid, findsOneWidget, reason: 'the community_reviews flow is open');
  final dynamic state = flowStateOf<dynamic>(tester.element(grid));
  final dynamic preview = state.preview;
  return (
    preview: preview == null
        ? null
        : (id: preview.id as ReviewId, headline: preview.headline as String),
  );
}

/// The grid's own scrollable.
Finder reviewsScrollable() => find.descendant(
  of: find.byKey(reviewsGridKey),
  matching: find.byType(Scrollable),
);

ScrollPosition reviewsScrollPosition(WidgetTester tester) =>
    tester.state<ScrollableState>(reviewsScrollable()).position;

/// How many reviews the grid holds (built or not): its child count.
int reviewsShown(WidgetTester tester) {
  final grid = tester.widget<SliverGrid>(
    find.descendant(
      of: find.byKey(reviewsGridKey),
      matching: find.byType(SliverGrid),
    ),
  );
  return (grid.delegate as SliverChildBuilderDelegate).childCount!;
}

/// Test-facing facts come from the fixture package, never from feature code:
/// the default set's records, in list order.
final List<ReviewRecord> defaultReviews = reviewRecords;

ReviewRecord reviewHeadlined(String headline) =>
    defaultReviews.firstWhere((r) => r.headline == headline);

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget reviewsTestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget communityReviewsFlowUnderTest() =>
    CommunityReviewsFlow(navigator: reviewsNavigator());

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
  communityFixtureSets.forEach(McFixtureSets.register);
}
