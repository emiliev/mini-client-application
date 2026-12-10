// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/analytics/the_screen_was_tracked.dart';
import 'package:mc_test_steps/analytics/the_screens_tracked_are.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_holds_the_next.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_utils/session.dart';

import './step/every_section_but_is_ready.dart';
import './step/every_section_but_shows_its_error.dart';
import './step/has_of_product_in_the_cart.dart';
import './step/i_leave_the_store.dart';
import './step/i_open_a_dialog_over_the_store_and_close_it.dart';
import './step/i_open_the_store.dart';
import './step/i_open_the_store_at_category.dart';
import './step/i_pull_the_store_to_refresh.dart';
import './step/i_tap_in_the_section.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/i_tap_retry_in_the_section_twice_in_quick_succession.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_category_page_of_is_open_titled.dart';
import './step/the_deals_section_shows_every_deal_with_both_prices.dart';
import './step/the_section_is_loading.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows_its_error_with_retry.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_session_ends_elsewhere.dart';
import './step/the_store_tap_was_tracked_with_section_kind_and_id.dart';

void main() {
  group('''Independent sections''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.default');
      await theBackendServes(tester, 'identity.default');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await hasOfProductInTheCart(tester, 'reader@mini-client.test', 1, 500060);
    }

    mcTestWidgets(
      '''Only the failing section shows an error; the other four render ('store.banners_error', 'banners')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'store.banners_error');
        await iOpenTheStore(tester);
        await onlyTheSectionShowsAnError(tester, 'banners');
        await theSectionWasViewedTimes(tester, 'banners', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'banners');
        await theSectionIsReady(tester, 'banners');
        await theSectionWasViewedTimes(tester, 'banners', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Only the failing section shows an error; the other four render ('store.deals_error', 'deals')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'store.deals_error');
        await iOpenTheStore(tester);
        await onlyTheSectionShowsAnError(tester, 'deals');
        await theSectionWasViewedTimes(tester, 'deals', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'deals');
        await theSectionIsReady(tester, 'deals');
        await theSectionWasViewedTimes(tester, 'deals', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Only the failing section shows an error; the other four render ('store.categories_error', 'categories')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'store.categories_error');
        await iOpenTheStore(tester);
        await onlyTheSectionShowsAnError(tester, 'categories');
        await theSectionWasViewedTimes(tester, 'categories', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'categories');
        await theSectionIsReady(tester, 'categories');
        await theSectionWasViewedTimes(tester, 'categories', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Only the failing section shows an error; the other four render ('store.featured_error', 'featured')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'store.featured_error');
        await iOpenTheStore(tester);
        await onlyTheSectionShowsAnError(tester, 'featured');
        await theSectionWasViewedTimes(tester, 'featured', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'featured');
        await theSectionIsReady(tester, 'featured');
        await theSectionWasViewedTimes(tester, 'featured', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Only the failing section shows an error; the other four render ('store.cart_error', 'cart')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'store.cart_error');
        await iOpenTheStore(tester);
        await onlyTheSectionShowsAnError(tester, 'cart');
        await theSectionWasViewedTimes(tester, 'cart', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'cart');
        await theSectionIsReady(tester, 'cart');
        await theSectionWasViewedTimes(tester, 'cart', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Every section sends its request when the store opens, before any scrolling''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/banners');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/deals');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/store/categories',
        );
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/store/featured',
        );
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets('''A slow section never blocks the others from rendering''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendHolds(tester, 'GET /v1/store/deals');
      await iOpenTheStore(tester);
      await theAppSends(tester, 'GET /v1/store/deals');
      await theSectionIsLoading(tester, 'deals');
      await theSectionIsReady(tester, 'banners');
      await theSectionIsReady(tester, 'categories');
      await theSectionIsReady(tester, 'featured');
      await theSectionIsReady(tester, 'cart');
      await theBackendReleases(tester, 'GET /v1/store/deals');
      await theSectionIsReady(tester, 'deals');
      await theDealsSectionShowsEveryDealWithBothPrices(tester);
    }, tags: ['T-0056-AC6']);
    mcTestWidgets(
      '''A refresh while a load is in flight ends on the refresh's answer, even when the old one arrives last''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/store/deals');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/deals');
        await theSectionIsLoading(tester, 'deals');
        await iPullTheStoreToRefresh(tester);
        await theSectionIsReady(tester, 'deals');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/store/deals');
        await theBackendFailsWith(
          tester,
          'GET /v1/store/deals',
          'server_error',
        );
        await theBackendReleases(tester, 'GET /v1/store/deals');
        await theSectionIsReady(tester, 'deals');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/deals');
        await theSectionWasViewedTimes(tester, 'deals', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''A failed refresh wins over an older load that succeeds after it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/store/deals');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/deals');
        await theBackendFailsWith(
          tester,
          'GET /v1/store/deals',
          'server_error',
        );
        await iPullTheStoreToRefresh(tester);
        await theSectionShowsItsErrorWithRetry(tester, 'deals');
        await theBackendRecovers(tester);
        await theBackendReleases(tester, 'GET /v1/store/deals');
        await theSectionShowsItsErrorWithRetry(tester, 'deals');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/deals');
        await theSectionWasViewedTimes(tester, 'deals', 0);
        await iTapRetryInTheSection(tester, 'deals');
        await theSectionIsReady(tester, 'deals');
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Pull to refresh reloads every section at once and keeps what is shown meanwhile''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await theBackendHolds(tester, 'GET /v1/store/banners');
        await theBackendHolds(tester, 'GET /v1/store/categories');
        await iPullTheStoreToRefresh(tester);
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/store/banners');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/store/deals');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/store/categories',
        );
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/store/featured',
        );
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/me/cart');
        await theSectionIsReady(tester, 'banners');
        await theSectionIsReady(tester, 'categories');
        await theBackendReleases(tester, 'GET /v1/store/banners');
        await theBackendReleases(tester, 'GET /v1/store/categories');
        await theSectionIsReady(tester, 'banners');
        await theSectionWasViewedTimes(tester, 'banners', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''Each section is viewed once per visit, never when it failed, and after its Retry succeeds''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/store/featured',
          'server_error',
        );
        await iOpenTheStore(tester);
        await theSectionWasViewedTimes(tester, 'banners', 1);
        await theSectionWasViewedTimes(tester, 'deals', 1);
        await theSectionWasViewedTimes(tester, 'categories', 1);
        await theSectionWasViewedTimes(tester, 'cart', 1);
        await theSectionWasViewedTimes(tester, 'featured', 0);
        await theAnalyticsEventWasTrackedWith(
          tester,
          'store_section_viewed',
          const bdd.DataTable([
            ['key', 'json'],
            ['section', '"deals"'],
          ]),
        );
        await iPullTheStoreToRefresh(tester);
        await theSectionWasViewedTimes(tester, 'deals', 1);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'featured');
        await theSectionWasViewedTimes(tester, 'featured', 1);
        await iTapInTheSection(tester, 'Heroes', 'categories');
        await iSwipeBack(tester);
        await theSectionWasViewedTimes(tester, 'deals', 1);
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''The screens are tracked in order for store, category and back''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Heroes', 'categories');
        await theCategoryPageOfIsOpenTitled(tester, 'heroes', 'Heroes');
        await iSwipeBack(tester);
        await theScreensTrackedAre(
          tester,
          'store_home, store_category, store_home',
        );
        await theScreenWasTracked(tester, 'store_category');
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''A store opened at a category tracks only the category screen''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStoreAtCategory(tester, 'heroes');
        await theCategoryPageOfIsOpenTitled(tester, 'heroes', 'Heroes');
        await theScreensTrackedAre(tester, 'store_category');
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('New this week', 'banners', 'comic', '500540')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'New this week', 'banners');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'banners',
          'comic',
          '500540',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('Heroes assemble', 'banners', 'category', 'heroes')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Heroes assemble', 'banners');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'banners',
          'category',
          'heroes',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('Amber season', 'banners', 'search', 'amber')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Amber season', 'banners');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'banners',
          'search',
          'amber',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('Amber Frontier #2', 'deals', 'comic', '501501')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Amber Frontier #2', 'deals');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'deals',
          'comic',
          '501501',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('Cosmic', 'categories', 'category', 'cosmic')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Cosmic', 'categories');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'categories',
          'category',
          'cosmic',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('Amber Crossing #1', 'featured', 'comic', '501740')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Amber Crossing #1', 'featured');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'featured',
          'comic',
          '501740',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Every kind of tap is tracked with its section, kind and id ('View cart', 'cart', 'cart', 'summary')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'View cart', 'cart');
        await theStoreTapWasTrackedWithSectionKindAndId(
          tester,
          'cart',
          'cart',
          'summary',
        );
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''A held section never blocks the other four (Verifier round) ('banners', 'GET /v1/store/banners')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/store/banners');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/banners');
        await theSectionIsLoading(tester, 'banners');
        await everySectionButIsReady(tester, 'banners');
        await theSectionWasViewedTimes(tester, 'banners', 0);
        await theBackendReleases(tester, 'GET /v1/store/banners');
        await theSectionIsReady(tester, 'banners');
        await theSectionWasViewedTimes(tester, 'banners', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''A held section never blocks the other four (Verifier round) ('deals', 'GET /v1/store/deals')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/store/deals');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/deals');
        await theSectionIsLoading(tester, 'deals');
        await everySectionButIsReady(tester, 'deals');
        await theSectionWasViewedTimes(tester, 'deals', 0);
        await theBackendReleases(tester, 'GET /v1/store/deals');
        await theSectionIsReady(tester, 'deals');
        await theSectionWasViewedTimes(tester, 'deals', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''A held section never blocks the other four (Verifier round) ('categories', 'GET /v1/store/categories')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/store/categories');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/categories');
        await theSectionIsLoading(tester, 'categories');
        await everySectionButIsReady(tester, 'categories');
        await theSectionWasViewedTimes(tester, 'categories', 0);
        await theBackendReleases(tester, 'GET /v1/store/categories');
        await theSectionIsReady(tester, 'categories');
        await theSectionWasViewedTimes(tester, 'categories', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''A held section never blocks the other four (Verifier round) ('featured', 'GET /v1/store/featured')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/store/featured');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/featured');
        await theSectionIsLoading(tester, 'featured');
        await everySectionButIsReady(tester, 'featured');
        await theSectionWasViewedTimes(tester, 'featured', 0);
        await theBackendReleases(tester, 'GET /v1/store/featured');
        await theSectionIsReady(tester, 'featured');
        await theSectionWasViewedTimes(tester, 'featured', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''A held section never blocks the other four (Verifier round) ('cart', 'GET /v1/me/cart')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await theSectionIsLoading(tester, 'cart');
        await everySectionButIsReady(tester, 'cart');
        await theSectionWasViewedTimes(tester, 'cart', 0);
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await theSectionIsReady(tester, 'cart');
        await theSectionWasViewedTimes(tester, 'cart', 1);
      },
      tags: ['T-0056-AC6'],
    );
    mcTestWidgets(
      '''A double Retry sends one request and recovers only its own section (Verifier round) ('banners', 'GET /v1/store/banners')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await theBackendReceivedRequestsFor(tester, 3, 'GET /v1/store/banners');
        await theBackendRecovers(tester);
        await iTapRetryInTheSectionTwiceInQuickSuccession(tester, 'banners');
        await theSectionIsReady(tester, 'banners');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/banners');
        await everySectionButShowsItsError(tester, 'banners');
        await theSectionWasViewedTimes(tester, 'banners', 1);
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''A double Retry sends one request and recovers only its own section (Verifier round) ('deals', 'GET /v1/store/deals')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await theBackendReceivedRequestsFor(tester, 3, 'GET /v1/store/deals');
        await theBackendRecovers(tester);
        await iTapRetryInTheSectionTwiceInQuickSuccession(tester, 'deals');
        await theSectionIsReady(tester, 'deals');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/deals');
        await everySectionButShowsItsError(tester, 'deals');
        await theSectionWasViewedTimes(tester, 'deals', 1);
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''A double Retry sends one request and recovers only its own section (Verifier round) ('categories', 'GET /v1/store/categories')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await theBackendReceivedRequestsFor(
          tester,
          3,
          'GET /v1/store/categories',
        );
        await theBackendRecovers(tester);
        await iTapRetryInTheSectionTwiceInQuickSuccession(tester, 'categories');
        await theSectionIsReady(tester, 'categories');
        await theBackendReceivedRequestsFor(
          tester,
          4,
          'GET /v1/store/categories',
        );
        await everySectionButShowsItsError(tester, 'categories');
        await theSectionWasViewedTimes(tester, 'categories', 1);
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''A double Retry sends one request and recovers only its own section (Verifier round) ('featured', 'GET /v1/store/featured')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await theBackendReceivedRequestsFor(
          tester,
          3,
          'GET /v1/store/featured',
        );
        await theBackendRecovers(tester);
        await iTapRetryInTheSectionTwiceInQuickSuccession(tester, 'featured');
        await theSectionIsReady(tester, 'featured');
        await theBackendReceivedRequestsFor(
          tester,
          4,
          'GET /v1/store/featured',
        );
        await everySectionButShowsItsError(tester, 'featured');
        await theSectionWasViewedTimes(tester, 'featured', 1);
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''A double Retry sends one request and recovers only its own section (Verifier round) ('cart', 'GET /v1/me/cart')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await theBackendReceivedRequestsFor(tester, 3, 'GET /v1/me/cart');
        await theBackendRecovers(tester);
        await iTapRetryInTheSectionTwiceInQuickSuccession(tester, 'cart');
        await theSectionIsReady(tester, 'cart');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/me/cart');
        await everySectionButShowsItsError(tester, 'cart');
        await theSectionWasViewedTimes(tester, 'cart', 1);
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''Leaving the store while the cart loads, then its late answer: nothing fails (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await iLeaveTheStore(tester);
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await noErrorWasReported(tester);
        await theSectionWasViewedTimes(tester, 'cart', 0);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''Leaving the store while the cart loads, a sign-out, then the late answer: nothing fails (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await iLeaveTheStore(tester);
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await noErrorWasReported(tester);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''Leaving the store while the cart loads, a same-user re-sign-in, then the late answer: nothing fails (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await iLeaveTheStore(tester);
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await noErrorWasReported(tester);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''Leaving the store while deals load: the late answer tracks nothing (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/store/deals');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/store/deals');
        await iLeaveTheStore(tester);
        await theBackendReleases(tester, 'GET /v1/store/deals');
        await theSectionWasViewedTimes(tester, 'deals', 0);
        await noErrorWasReported(tester);
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''A dialog over the store changes nothing: no reload, no second view (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iOpenADialogOverTheStoreAndCloseIt(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/deals');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
        await theSectionWasViewedTimes(tester, 'deals', 1);
        await theSectionWasViewedTimes(tester, 'cart', 1);
        await theScreensTrackedAre(tester, 'store_home');
      },
      tags: ['T-0056-AC7'],
    );
    mcTestWidgets(
      '''Store, category, back, category, back: views once, screens in order (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Heroes', 'categories');
        await iSwipeBack(tester);
        await iTapInTheSection(tester, 'Cosmic', 'categories');
        await iSwipeBack(tester);
        await theScreensTrackedAre(
          tester,
          'store_home, store_category, store_home, store_category, store_home',
        );
        await theSectionWasViewedTimes(tester, 'banners', 1);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/banners');
      },
      tags: ['T-0056-AC7'],
    );
  });
}
