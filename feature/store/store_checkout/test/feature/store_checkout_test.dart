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
import './step/i_open_the_purchase_flow.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_field_shows.dart';
import './step/the_flow_completed_with.dart';
import './step/the_flow_has_not_completed.dart';
import './step/the_session_ends_elsewhere.dart';

void main() {
  group('''Create a purchase in 3 steps''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'commerce.purchases');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
    }

    mcTestWidgets('''The first step opens with an empty order reference''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePurchaseFlow(tester);
      await iAmOnStep(tester, 1);
      await iSee(tester, 'Checkout');
      await theFieldShows(tester, 'Order reference', '');
    }, tags: ['MC-store_checkout-01', 'smoke']);
    mcTestWidgets('''An empty order reference blocks the first step''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePurchaseFlow(tester);
      await iTap(tester, 'Next');
      await theErrorShowsUnderTheField(
        tester,
        'Enter a order reference.',
        'Order reference',
      );
      await iAmOnStep(tester, 1);
    }, tags: ['MC-store_checkout-02']);
    mcTestWidgets('''Back keeps what was entered''', (tester) async {
      await bddSetUp(tester);
      await iOpenThePurchaseFlow(tester);
      await iEnterInTheField(tester, 'Gift for Ada', 'Order reference');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 2);
      await iTap(tester, 'Back');
      await iAmOnStep(tester, 1);
      await theFieldShows(tester, 'Order reference', 'Gift for Ada');
    }, tags: ['MC-store_checkout-03']);
    mcTestWidgets('''Finishing sends one request and ends with the new id''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePurchaseFlow(tester);
      await iEnterInTheField(tester, 'Gift for Ada', 'Order reference');
      await iTap(tester, 'Next');
      await iEnterInTheField(
        tester,
        'Please wrap the omnibus.',
        'Note for the store',
      );
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 3);
      await iSee(tester, 'Order reference: Gift for Ada');
      await iTap(tester, 'Send purchase');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/purchases');
      await theFlowCompletedWith(tester, 'od-1');
    }, tags: ['MC-store_checkout-04']);
    mcTestWidgets('''A double tap on the last step sends one request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePurchaseFlow(tester);
      await iEnterInTheField(tester, 'Gift for Ada', 'Order reference');
      await iTap(tester, 'Next');
      await iEnterInTheField(
        tester,
        'Please wrap the omnibus.',
        'Note for the store',
      );
      await iTap(tester, 'Next');
      await iTapTwiceInQuickSuccession(tester, 'Send purchase');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/purchases');
      await theFlowCompletedWith(tester, 'od-1');
    }, tags: ['MC-store_checkout-05']);
    mcTestWidgets(
      '''A order reference the backend refuses takes the wizard back to the first step''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePurchaseFlow(tester);
        await iEnterInTheField(tester, 'Weekend restock', 'Order reference');
        await iTap(tester, 'Next');
        await iEnterInTheField(
          tester,
          'Please wrap the omnibus.',
          'Note for the store',
        );
        await iTap(tester, 'Next');
        await iTap(tester, 'Send purchase');
        await theBackendAnsweredWith(tester, 'POST /v1/me/purchases', 400);
        await iAmOnStep(tester, 1);
        await theErrorShowsUnderTheField(
          tester,
          'This order reference was not accepted.',
          'Order reference',
        );
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-store_checkout-06'],
    );
    mcTestWidgets(
      '''A too long order reference is refused before a request is spent on it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePurchaseFlow(tester);
        await iEnterInTheField(
          tester,
          'ddddddddddddddddddddddddddddddddddddddddddddddddd',
          'Order reference',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Use at most 40 characters.',
          'Order reference',
        );
      },
      tags: ['MC-store_checkout-07'],
    );
    mcTestWidgets(
      '''A session that ends while the save runs hands out no result''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePurchaseFlow(tester);
        await iEnterInTheField(tester, 'Gift for Ada', 'Order reference');
        await iTap(tester, 'Next');
        await iEnterInTheField(
          tester,
          'Please wrap the omnibus.',
          'Note for the store',
        );
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/purchases');
        await iTap(tester, 'Send purchase');
        await theAppSends(tester, 'POST /v1/me/purchases');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'POST /v1/me/purchases');
        await iSee(tester, 'You are no longer signed in as before');
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-store_checkout-08'],
    );
  });
}
