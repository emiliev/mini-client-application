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

import './step/i_dont_see_the_purchase_preview.dart';
import './step/i_open_the_purchases_list.dart';
import './step/i_scroll_the_purchases_list_until_i_see.dart';
import './step/i_scroll_the_purchases_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_purchases_in_reference_order_with_their_bundled_art.dart';
import './step/i_see_the_purchase_preview_for.dart';
import './step/the_app_was_asked_to_open_purchase.dart';
import './step/the_purchases_list_keeps_its_scroll_position.dart';
import './step/the_purchases_list_shows_purchases.dart';

void main() {
  group('''Browse purchases''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.purchases');
    }

    mcTestWidgets('''The first page lists 24 purchases in reference order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePurchasesList(tester);
      await iSee(tester, 'My orders');
      await theBackendReceived(tester, 'GET /v1/purchases?offset=0&limit=24');
      await iSeeTheFirstPurchasesInReferenceOrderWithTheirBundledArt(
        tester,
        24,
      );
    }, tags: ['MC-store_orders-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenThePurchasesList(tester);
      await iScrollThePurchasesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/purchases?offset=24&limit=24',
      );
      await thePurchasesListShowsPurchases(tester, 48);
    }, tags: ['MC-store_orders-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePurchasesList(tester);
      await iTap(tester, 'Birthday bundle');
      await iSeeThePurchasePreviewFor(tester, 'Birthday bundle');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenPurchase(tester, 'Birthday bundle');
    }, tags: ['MC-store_orders-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePurchasesList(tester);
        await iScrollThePurchasesListUntilISee(tester, 'Midnight haul');
        await iTap(tester, 'Midnight haul');
        await iSwipeBack(tester);
        await iDontSeeThePurchasePreview(tester);
        await thePurchasesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-store_orders-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/purchases', 'server_error');
      await iOpenThePurchasesList(tester);
      await iSee(tester, 'Purchases could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Birthday bundle');
    }, tags: ['MC-store_orders-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenThePurchasesList(tester);
        await iTap(tester, 'Birthday bundle');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-store_orders-06'],
    );
    mcTestWidgets(
      '''Tapping a purchase previews that purchase ('Birthday haul', 'Birthday haul')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePurchasesList(tester);
        await iTap(tester, 'Birthday haul');
        await iSeeThePurchasePreviewFor(tester, 'Birthday haul');
      },
      tags: ['MC-store_orders-08'],
    );
    mcTestWidgets(
      '''Tapping a purchase previews that purchase ('Birthday picks', 'Birthday picks')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePurchasesList(tester);
        await iTap(tester, 'Birthday picks');
        await iSeeThePurchasePreviewFor(tester, 'Birthday picks');
      },
      tags: ['MC-store_orders-08'],
    );
  });
}
