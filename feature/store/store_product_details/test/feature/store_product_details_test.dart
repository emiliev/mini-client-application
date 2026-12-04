// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import './step/i_open_product.dart';
import './step/i_open_product_on_two_pages.dart';
import './step/i_tap_on_page.dart';
import './step/page_shows.dart';
import './step/product_is_a_favourite_of.dart';
import './step/signing_in_is_cancelled.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_favourite_toggle_shows_enabled_and_on.dart';

void main() {
  group('''A product's page''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.products');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''The page loads the product''', (tester) async {
      await bddSetUp(tester);
      await iOpenProduct(tester, 540018);
      await theBackendReceived(tester, 'GET /v1/products/540018');
      await iSee(tester, 'Deluxe Bundle');
      await iSee(tester, 'Add to favourites');
    }, tags: ['MC-store_product_details-01', 'smoke']);
    mcTestWidgets('''An unknown product says so''', (tester) async {
      await bddSetUp(tester);
      await iOpenProduct(tester, 545655);
      await iSee(tester, 'Product not found');
    }, tags: ['MC-store_product_details-02']);
    mcTestWidgets('''A failed load offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/products/540018',
        'server_error',
      );
      await iOpenProduct(tester, 540018);
      await iSee(tester, 'The product could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Deluxe Bundle');
    }, tags: ['MC-store_product_details-03']);
    mcTestWidgets('''A signed-in reader favourites the product''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenProduct(tester, 540018);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theFavouriteToggleShowsEnabledAndOn(
        tester,
        'Remove from favourites',
      );
      await productIsAFavouriteOf(tester, 540018, 'reader@mini-client.test');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
    }, tags: ['MC-store_product_details-04']);
    mcTestWidgets(
      '''Backing out of sign-in changes nothing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenProduct(tester, 540018);
        await iTap(tester, 'Add to favourites');
        await signingInIsCancelled(tester);
        await iSee(tester, 'Add to favourites');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          '* /v1/me/favourites/:kind/:id',
        );
      },
      tags: ['MC-store_product_details-05'],
    );
    mcTestWidgets('''In German the toggle comes from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenProduct(tester, 540018);
      await iSee(tester, 'Zu Favoriten hinzufügen');
    }, tags: ['MC-store_product_details-06']);
    mcTestWidgets('''Two pages of the same product agree on the favourite''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenProductOnTwoPages(tester, 540018);
      await iTapOnPage(tester, 'Add to favourites', 1);
      await pageShows(tester, 2, 'Remove from favourites');
    }, tags: ['MC-store_product_details-07']);
  });
}
