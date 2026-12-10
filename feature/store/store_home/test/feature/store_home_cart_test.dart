// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/assertions/the_session_belongs_to.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_holds_the_next.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_a_token_of.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_bearer_of.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/signs_in_just_before_the_app_sends.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_utils/session.dart';

import './step/has_of_product_in_the_cart.dart';
import './step/i_open_the_store.dart';
import './step/i_pull_the_store_to_refresh.dart';
import './step/i_tap_in_the_section.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/signing_in_is_cancelled.dart';
import './step/signing_in_succeeds_as.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_cart_section_shows_the_cart_of.dart';
import './step/the_section_is_loading.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';
import './step/the_section_shows_its_error_with_retry.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_session_ends_elsewhere.dart';

void main() {
  group('''The cart summary follows the session''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.default');
      await theBackendServes(tester, 'identity.default');
      await hasOfProductInTheCart(tester, 'reader@mini-client.test', 2, 500060);
      await hasOfProductInTheCart(
        tester,
        'collector@mini-client.test',
        1,
        500120,
      );
    }

    mcTestWidgets(
      '''Signed out, the cart waits for sign-in and then shows that user's cart''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Sign in', 'cart');
        await theAppWasAskedToSignInTime(tester, 1);
        await theSectionShows(tester, 'cart', 'Waiting for you to sign in.');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/me/cart');
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
        await theBackendReceivedWithTheBearerOf(
          tester,
          'GET /v1/me/cart',
          'reader@mini-client.test',
        );
        await theSectionWasViewedTimes(tester, 'cart', 1);
      },
      tags: ['T-0056-AC3', 'smoke'],
    );
    mcTestWidgets(
      '''Signed out, backing out of sign-in keeps the summary hidden and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Sign in', 'cart');
        await signingInIsCancelled(tester);
        await theSectionShows(tester, 'cart', 'Sign in to see your cart.');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/me/cart');
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets('''Signed out, a double tap asks to sign in once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheStore(tester);
      await iTapInTheSectionTwiceInQuickSuccession(tester, 'Sign in', 'cart');
      await theAppWasAskedToSignInTime(tester, 1);
      await signingInSucceedsAs(tester, 'reader@mini-client.test');
      await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
    }, tags: ['T-0056-AC3']);
    mcTestWidgets(
      '''A user switch elsewhere reloads the cart for the new user''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheStore(tester);
        await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theCartSectionShowsTheCartOf(
          tester,
          'collector@mini-client.test',
        );
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/me/cart');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A user switch while the cart is loading drops the old user's answer''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendHoldsTheNext(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await theSectionIsLoading(tester, 'cart');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theCartSectionShowsTheCartOf(
          tester,
          'collector@mini-client.test',
        );
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await theCartSectionShowsTheCartOf(
          tester,
          'collector@mini-client.test',
        );
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/me/cart');
        await theSectionWasViewedTimes(tester, 'cart', 1);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A sign-out while the cart is loading shows the signed-out offer, not the old cart''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendHolds(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await theSectionShows(tester, 'cart', 'Sign in to see your cart.');
        await theSectionWasViewedTimes(tester, 'cart', 0);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets('''A sign-out elsewhere hides the summary again''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenTheStore(tester);
      await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
      await theSessionEndsElsewhere(tester);
      await theSectionShows(tester, 'cart', 'Sign in to see your cart.');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
    }, tags: ['T-0056-AC3']);
    mcTestWidgets(
      '''A sign-in elsewhere while the store waits for its own sign-in loads the cart once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Sign in', 'cart');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theCartSectionShowsTheCartOf(
          tester,
          'collector@mini-client.test',
        );
        await signingInIsCancelled(tester);
        await theCartSectionShowsTheCartOf(
          tester,
          'collector@mini-client.test',
        );
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A failed cart read says so in its own section, and Retry reads it again''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(tester, 'GET /v1/me/cart', 'server_error');
        await iOpenTheStore(tester);
        await theSectionShowsItsErrorWithRetry(tester, 'cart');
        await theSectionIsReady(tester, 'deals');
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'cart');
        await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''Pull to refresh while signed out reloads the store and not the cart''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iPullTheStoreToRefresh(tester);
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/store/deals');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/me/cart');
        await theSectionShows(tester, 'cart', 'Sign in to see your cart.');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A user switch right before the cart read is sent shows the new user's cart and nothing fails''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'GET /v1/me/cart',
        );
        await iOpenTheStore(tester);
        await theAppFinishesWritingToStorage(tester);
        await theCartSectionShowsTheCartOf(
          tester,
          'collector@mini-client.test',
        );
        await theSessionBelongsTo(tester, 'collector@mini-client.test');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
        await theBackendReceivedWithATokenOf(
          tester,
          'GET /v1/me/cart',
          'collector@mini-client.test',
        );
        await noErrorWasReported(tester);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A same-user re-sign-in while the cart is loading ends on that user's cart (review round)''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendHoldsTheNext(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await theSectionIsLoading(tester, 'cart');
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/me/cart');
        await theSectionWasViewedTimes(tester, 'cart', 1);
      },
      tags: ['T-0056-AC3'],
    );
  });
}
