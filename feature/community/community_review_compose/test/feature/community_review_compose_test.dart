// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_am_on_step.dart';
import './step/i_enter_in_the_field.dart';
import './step/i_open_the_review_flow.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_field_shows.dart';
import './step/the_flow_completed_with.dart';
import './step/the_flow_has_not_completed.dart';
import './step/the_session_ends_elsewhere.dart';

void main() {
  group('''Create a review in 3 steps''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'community.reviews');
      await iAmSignedInAs(tester, 'collector@mini-client.test');
    }

    mcTestWidgets('''The first step opens with an empty headline''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReviewFlow(tester);
      await iAmOnStep(tester, 1);
      await iSee(tester, 'Write a review');
      await theFieldShows(tester, 'Headline', '');
    }, tags: ['MC-community_review_compose-01', 'smoke']);
    mcTestWidgets('''An empty headline blocks the first step''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReviewFlow(tester);
      await iTap(tester, 'Next');
      await theErrorShowsUnderTheField(tester, 'Enter a headline.', 'Headline');
      await iAmOnStep(tester, 1);
    }, tags: ['MC-community_review_compose-02']);
    mcTestWidgets('''Back keeps what was entered''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheReviewFlow(tester);
      await iEnterInTheField(tester, 'A slow burn that pays off', 'Headline');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 2);
      await iTap(tester, 'Back');
      await iAmOnStep(tester, 1);
      await theFieldShows(tester, 'Headline', 'A slow burn that pays off');
    }, tags: ['MC-community_review_compose-03']);
    mcTestWidgets('''Finishing sends one request and ends with the new id''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReviewFlow(tester);
      await iEnterInTheField(tester, 'A slow burn that pays off', 'Headline');
      await iTap(tester, 'Next');
      await iEnterInTheField(
        tester,
        'The last page changes how the whole run reads.',
        'Review',
      );
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 3);
      await iSee(tester, 'Headline: A slow burn that pays off');
      await iTap(tester, 'Send review');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/reviews');
      await theFlowCompletedWith(tester, 'rv-1');
    }, tags: ['MC-community_review_compose-04']);
    mcTestWidgets('''A double tap on the last step sends one request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReviewFlow(tester);
      await iEnterInTheField(tester, 'A slow burn that pays off', 'Headline');
      await iTap(tester, 'Next');
      await iEnterInTheField(
        tester,
        'The last page changes how the whole run reads.',
        'Review',
      );
      await iTap(tester, 'Next');
      await iTapTwiceInQuickSuccession(tester, 'Send review');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/reviews');
      await theFlowCompletedWith(tester, 'rv-1');
    }, tags: ['MC-community_review_compose-05']);
    mcTestWidgets(
      '''A headline the backend refuses takes the wizard back to the first step''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReviewFlow(tester);
        await iEnterInTheField(tester, 'Such a clever return', 'Headline');
        await iTap(tester, 'Next');
        await iEnterInTheField(
          tester,
          'The last page changes how the whole run reads.',
          'Review',
        );
        await iTap(tester, 'Next');
        await iTap(tester, 'Send review');
        await theBackendAnsweredWith(tester, 'POST /v1/me/reviews', 400);
        await iAmOnStep(tester, 1);
        await theErrorShowsUnderTheField(
          tester,
          'This headline was not accepted.',
          'Headline',
        );
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-community_review_compose-06'],
    );
    mcTestWidgets(
      '''A too long headline is refused before a request is spent on it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReviewFlow(tester);
        await iEnterInTheField(
          tester,
          'ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd',
          'Headline',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Use at most 80 characters.',
          'Headline',
        );
      },
      tags: ['MC-community_review_compose-07'],
    );
    mcTestWidgets(
      '''A session that ends while the save runs hands out no result''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReviewFlow(tester);
        await iEnterInTheField(tester, 'A slow burn that pays off', 'Headline');
        await iTap(tester, 'Next');
        await iEnterInTheField(
          tester,
          'The last page changes how the whole run reads.',
          'Review',
        );
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/reviews');
        await iTap(tester, 'Send review');
        await theAppSends(tester, 'POST /v1/me/reviews');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'POST /v1/me/reviews');
        await iSee(tester, 'You are no longer signed in as before');
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-community_review_compose-08'],
    );
  });
}
