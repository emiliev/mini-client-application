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

import './step/i_dont_see_the_promotion_preview.dart';
import './step/i_open_the_promotions_list.dart';
import './step/i_scroll_the_promotions_list_until_i_see.dart';
import './step/i_scroll_the_promotions_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_promotions_in_name_order_with_their_bundled_art.dart';
import './step/i_see_the_promotion_preview_for.dart';
import './step/the_app_was_asked_to_open_promotion.dart';
import './step/the_promotions_list_keeps_its_scroll_position.dart';
import './step/the_promotions_list_shows_promotions.dart';

void main() {
  group('''Browse promotions''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.promotions');
    }

    mcTestWidgets('''The first page lists 24 promotions in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePromotionsList(tester);
      await iSee(tester, 'Promotions');
      await theBackendReceived(tester, 'GET /v1/promotions?offset=0&limit=24');
      await iSeeTheFirstPromotionsInNameOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-store_promotions-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenThePromotionsList(tester);
      await iScrollThePromotionsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/promotions?offset=24&limit=24',
      );
      await thePromotionsListShowsPromotions(tester, 48);
    }, tags: ['MC-store_promotions-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenThePromotionsList(tester);
      await iTap(tester, 'Autumn Clearance');
      await iSeeThePromotionPreviewFor(tester, 'Autumn Clearance');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenPromotion(tester, 'Autumn Clearance');
    }, tags: ['MC-store_promotions-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePromotionsList(tester);
        await iScrollThePromotionsListUntilISee(tester, 'Midnight Markdown');
        await iTap(tester, 'Midnight Markdown');
        await iSwipeBack(tester);
        await iDontSeeThePromotionPreview(tester);
        await thePromotionsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-store_promotions-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/promotions', 'server_error');
      await iOpenThePromotionsList(tester);
      await iSee(tester, 'Promotions could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Autumn Bonus Week');
    }, tags: ['MC-store_promotions-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenThePromotionsList(tester);
        await iTap(tester, 'Autumn Clearance');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-store_promotions-06'],
    );
    mcTestWidgets(
      '''Tapping a promotion previews that promotion ('Autumn Double Points', 'Autumn Double Points')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePromotionsList(tester);
        await iTap(tester, 'Autumn Double Points');
        await iSeeThePromotionPreviewFor(tester, 'Autumn Double Points');
      },
      tags: ['MC-store_promotions-08'],
    );
    mcTestWidgets(
      '''Tapping a promotion previews that promotion ('Autumn Clearance', 'Autumn Clearance')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenThePromotionsList(tester);
        await iTap(tester, 'Autumn Clearance');
        await iSeeThePromotionPreviewFor(tester, 'Autumn Clearance');
      },
      tags: ['MC-store_promotions-08'],
    );
  });
}
