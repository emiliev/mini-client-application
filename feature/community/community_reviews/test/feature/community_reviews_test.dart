// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_dont_see_the_review_preview.dart';
import './step/i_open_the_reviews_list.dart';
import './step/i_scroll_the_reviews_list_until_i_see.dart';
import './step/i_scroll_the_reviews_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_reviews_in_headline_order_with_their_bundled_art.dart';
import './step/i_see_the_review_preview_for.dart';
import './step/the_app_was_asked_to_open_review.dart';
import './step/the_reviews_list_keeps_its_scroll_position.dart';
import './step/the_reviews_list_shows_reviews.dart';

void main() {
  group('''Browse reviews''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'community.reviews');
    }

    mcTestWidgets('''The first page lists 20 reviews in headline order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReviewsList(tester);
      await iSee(tester, 'Reviews');
      await theBackendReceived(tester, 'GET /v1/reviews?offset=0&limit=20');
      await iSeeTheFirstReviewsInHeadlineOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-community_reviews-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheReviewsList(tester);
      await iScrollTheReviewsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/reviews?offset=20&limit=20',
      );
      await theReviewsListShowsReviews(tester, 40);
    }, tags: ['MC-community_reviews-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReviewsList(tester);
      await iTap(tester, 'A bold debut');
      await iSeeTheReviewPreviewFor(tester, 'A bold debut');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenReview(tester, 'A bold debut');
    }, tags: ['MC-community_reviews-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReviewsList(tester);
        await iScrollTheReviewsListUntilISee(tester, 'A quiet run');
        await iTap(tester, 'A quiet run');
        await iSwipeBack(tester);
        await iDontSeeTheReviewPreview(tester);
        await theReviewsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-community_reviews-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/reviews', 'server_error');
      await iOpenTheReviewsList(tester);
      await iSee(tester, 'Reviews could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'A bold debut');
    }, tags: ['MC-community_reviews-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheReviewsList(tester);
        await iTap(tester, 'A bold debut');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-community_reviews-06'],
    );
    mcTestWidgets(
      '''Tapping a review previews that review ('A bold page turner', 'A bold page turner')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReviewsList(tester);
        await iTap(tester, 'A bold page turner');
        await iSeeTheReviewPreviewFor(tester, 'A bold page turner');
      },
      tags: ['MC-community_reviews-08'],
    );
    mcTestWidgets(
      '''Tapping a review previews that review ('A bold first issue', 'A bold first issue')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReviewsList(tester);
        await iTap(tester, 'A bold first issue');
        await iSeeTheReviewPreviewFor(tester, 'A bold first issue');
      },
      tags: ['MC-community_reviews-08'],
    );
  });
}
