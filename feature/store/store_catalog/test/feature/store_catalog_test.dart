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

import './step/i_dont_see_the_product_preview.dart';
import './step/i_open_the_products_list.dart';
import './step/i_scroll_the_products_list_until_i_see.dart';
import './step/i_scroll_the_products_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_products_in_name_order_with_their_bundled_art.dart';
import './step/i_see_the_product_preview_for.dart';
import './step/the_app_was_asked_to_open_product.dart';
import './step/the_products_list_keeps_its_scroll_position.dart';
import './step/the_products_list_shows_products.dart';

void main() {
  group('''Browse products''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.products');
    }

    mcTestWidgets('''The first page lists 20 products in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheProductsList(tester);
      await iSee(tester, 'Catalogue');
      await theBackendReceived(tester, 'GET /v1/products?offset=0&limit=20');
      await iSeeTheFirstProductsInNameOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-store_catalog-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheProductsList(tester);
      await iScrollTheProductsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/products?offset=20&limit=20',
      );
      await theProductsListShowsProducts(tester, 40);
    }, tags: ['MC-store_catalog-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheProductsList(tester);
      await iTap(tester, 'Anniversary Edition');
      await iSeeTheProductPreviewFor(tester, 'Anniversary Edition');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenProduct(tester, 'Anniversary Edition');
    }, tags: ['MC-store_catalog-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheProductsList(tester);
        await iScrollTheProductsListUntilISee(tester, 'Omnibus Art Print');
        await iTap(tester, 'Omnibus Art Print');
        await iSwipeBack(tester);
        await iDontSeeTheProductPreview(tester);
        await theProductsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-store_catalog-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/products', 'server_error');
      await iOpenTheProductsList(tester);
      await iSee(tester, 'Products could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Anniversary Art Print');
    }, tags: ['MC-store_catalog-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheProductsList(tester);
        await iTap(tester, 'Anniversary Edition');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-store_catalog-06'],
    );
    mcTestWidgets(
      '''Tapping a product previews that product ('Anniversary Bundle', 'Anniversary Bundle')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheProductsList(tester);
        await iTap(tester, 'Anniversary Bundle');
        await iSeeTheProductPreviewFor(tester, 'Anniversary Bundle');
      },
      tags: ['MC-store_catalog-08'],
    );
    mcTestWidgets(
      '''Tapping a product previews that product ('Anniversary Box Set', 'Anniversary Box Set')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheProductsList(tester);
        await iTap(tester, 'Anniversary Box Set');
        await iSeeTheProductPreviewFor(tester, 'Anniversary Box Set');
      },
      tags: ['MC-store_catalog-08'],
    );
  });
}
