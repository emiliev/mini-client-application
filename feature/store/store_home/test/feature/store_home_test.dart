// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/no_analytics_event_was_tracked.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_bearer_of.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_flag_is.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/has_of_product_in_the_cart.dart';
import './step/i_open_the_store.dart';
import './step/i_open_the_store_at_category.dart';
import './step/i_pull_the_store_to_refresh.dart';
import './step/i_scroll_the_category_to_the_end.dart';
import './step/i_tap_and_in_the_section_in_quick_succession.dart';
import './step/i_tap_in_the_section.dart';
import './step/i_tap_in_the_section_and_again_after_milliseconds.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_on_the_category_page.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/i_tap_retry_in_the_section_twice_in_quick_succession.dart';
import './step/the_app_was_asked_to_open_comic_times.dart';
import './step/the_app_was_asked_to_open_comic_times_then_comic.dart';
import './step/the_app_was_asked_to_open_no_comic.dart';
import './step/the_app_was_asked_to_open_the_cart_times.dart';
import './step/the_app_was_asked_to_search_for.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_banners_section_shows_every_banner_of_the_store.dart';
import './step/the_cart_section_shows_the_cart_of.dart';
import './step/the_categories_section_shows_every_category_of_the_store.dart';
import './step/the_category_page_of_is_open_titled.dart';
import './step/the_category_page_shows_the_first_products_of.dart';
import './step/the_deals_section_shows_every_deal_with_both_prices.dart';
import './step/the_featured_section_shows_every_featured_comic_with_its_price.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';
import './step/the_section_shows_its_error_with_retry.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';

void main() {
  group('''The store front''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.default');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''Signed in, the five sections show the store in order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await hasOfProductInTheCart(tester, 'reader@mini-client.test', 2, 500060);
      await hasOfProductInTheCart(tester, 'reader@mini-client.test', 1, 500120);
      await iOpenTheStore(tester);
      await theSectionsAre(
        tester,
        'Highlights, Deals, Categories, Featured, Your cart',
      );
      await theBannersSectionShowsEveryBannerOfTheStore(tester);
      await theDealsSectionShowsEveryDealWithBothPrices(tester);
      await theCategoriesSectionShowsEveryCategoryOfTheStore(tester);
      await theFeaturedSectionShowsEveryFeaturedComicWithItsPrice(tester);
      await theCartSectionShowsTheCartOf(tester, 'reader@mini-client.test');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/banners');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/deals');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/store/categories',
      );
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/featured');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/cart');
      await theBackendReceivedWithTheBearerOf(
        tester,
        'GET /v1/me/cart',
        'reader@mini-client.test',
      );
    }, tags: ['T-0056-AC1', 'smoke']);
    mcTestWidgets(
      '''Signed out, the cart summary is hidden and nothing asks for it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await theSectionsAre(
          tester,
          'Highlights, Deals, Categories, Featured, Your cart',
        );
        await theSectionShows(tester, 'cart', 'Sign in to see your cart.');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/me/cart');
        await theAppWasAskedToSignInTime(tester, 0);
      },
      tags: ['T-0056-AC1'],
    );
    mcTestWidgets(
      '''With the featured flag off, the featured section is absent and never requested''',
      (tester) async {
        await bddSetUp(tester);
        await theFlagIs(tester, 'store.home_featured', false);
        await iOpenTheStore(tester);
        await theSectionsAre(
          tester,
          'Highlights, Deals, Categories, Your cart',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'GET /v1/store/featured',
        );
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/deals');
        await theSectionWasViewedTimes(tester, 'featured', 0);
        await theSectionWasViewedTimes(tester, 'deals', 1);
      },
      tags: ['T-0056-AC1', 'T-0056-AC7'],
    );
    mcTestWidgets(
      '''With the featured flag on, the featured section is there (control)''',
      (tester) async {
        await bddSetUp(tester);
        await theFlagIs(tester, 'store.home_featured', true);
        await iOpenTheStore(tester);
        await theSectionsAre(
          tester,
          'Highlights, Deals, Categories, Featured, Your cart',
        );
        await theFeaturedSectionShowsEveryFeaturedComicWithItsPrice(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/store/featured',
        );
      },
      tags: ['T-0056-AC1', 'T-0056-AC7'],
    );
    mcTestWidgets(
      '''A flag value of the wrong type is the default: featured shows''',
      (tester) async {
        await bddSetUp(tester);
        await theFlagIs(tester, 'store.home_featured', 'off');
        await iOpenTheStore(tester);
        await theSectionsAre(
          tester,
          'Highlights, Deals, Categories, Featured, Your cart',
        );
      },
      tags: ['T-0056-AC1'],
    );
    mcTestWidgets(
      '''When every store route fails, each section shows its own error and each Retry recovers only its own section''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await theSectionShowsItsErrorWithRetry(tester, 'banners');
        await theSectionShowsItsErrorWithRetry(tester, 'deals');
        await theSectionShowsItsErrorWithRetry(tester, 'categories');
        await theSectionShowsItsErrorWithRetry(tester, 'featured');
        await theSectionShowsItsErrorWithRetry(tester, 'cart');
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'deals');
        await theSectionIsReady(tester, 'deals');
        await theSectionShowsItsErrorWithRetry(tester, 'banners');
        await theSectionShowsItsErrorWithRetry(tester, 'categories');
        await theSectionShowsItsErrorWithRetry(tester, 'featured');
        await theSectionShowsItsErrorWithRetry(tester, 'cart');
        await theBackendReceivedRequestsFor(tester, 3, 'GET /v1/store/banners');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/deals');
        await iTapRetryInTheSection(tester, 'banners');
        await theSectionIsReady(tester, 'banners');
        await theSectionShowsItsErrorWithRetry(tester, 'categories');
        await iTapRetryInTheSection(tester, 'categories');
        await iTapRetryInTheSection(tester, 'featured');
        await iTapRetryInTheSection(tester, 'cart');
        await theSectionIsReady(tester, 'categories');
        await theSectionIsReady(tester, 'featured');
        await theSectionShows(tester, 'cart', 'Your cart is empty.');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/banners');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/deals');
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/me/cart');
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets('''A double tap on Retry loads the section once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/store/deals', 'server_error');
      await iOpenTheStore(tester);
      await theSectionShowsItsErrorWithRetry(tester, 'deals');
      await theBackendRecovers(tester);
      await iTapRetryInTheSectionTwiceInQuickSuccession(tester, 'deals');
      await theSectionIsReady(tester, 'deals');
      await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/store/deals');
    }, tags: ['T-0056-AC2']);
    mcTestWidgets('''An empty store shows each section's empty state''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendRunsTheScenario(tester, 'commerce.empty');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenTheStore(tester);
      await theSectionShows(tester, 'banners', 'No highlights right now.');
      await theSectionShows(tester, 'deals', 'No deals right now.');
      await theSectionShows(tester, 'categories', 'No categories yet.');
      await theSectionShows(
        tester,
        'featured',
        'Nothing is featured right now.',
      );
      await theSectionShows(tester, 'cart', 'Your cart is empty.');
      await noAnalyticsEventWasTracked(tester);
    }, tags: ['T-0056-AC2']);
    mcTestWidgets('''A deal opens its comic, once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheStore(tester);
      await iTapInTheSection(tester, 'Amber Frontier #2', 'deals');
      await theAppWasAskedToOpenComicTimes(tester, 501501, 1);
      await theAnalyticsEventWasTrackedWith(
        tester,
        'store_item_tapped',
        const bdd.DataTable([
          ['key', 'json'],
          ['section', '"deals"'],
          ['kind', '"comic"'],
          ['id', '"501501"'],
        ]),
      );
    }, tags: ['T-0056-AC3']);
    mcTestWidgets(
      '''A second tap on a deal within 500 ms is ignored; one after it opens the comic again''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSectionTwiceInQuickSuccession(
          tester,
          'Amber Frontier #2',
          'deals',
        );
        await theAppWasAskedToOpenComicTimes(tester, 501501, 1);
        await iTapInTheSectionAndAgainAfterMilliseconds(
          tester,
          'Amber Frontier #2',
          'deals',
          499,
        );
        await theAppWasAskedToOpenComicTimes(tester, 501501, 2);
        await iTapInTheSectionAndAgainAfterMilliseconds(
          tester,
          'Amber Frontier #2',
          'deals',
          500,
        );
        await theAppWasAskedToOpenComicTimes(tester, 501501, 4);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''Two different deals tapped in one frame open both comics''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapAndInTheSectionInQuickSuccession(
          tester,
          'Amber Frontier #2',
          'Brass Reckoning #1',
          'deals',
        );
        await theAppWasAskedToOpenComicTimesThenComic(
          tester,
          501501,
          1,
          502240,
        );
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A second category tapped while the first opens keeps the first''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapAndInTheSectionInQuickSuccession(
          tester,
          'Heroes',
          'Villains',
          'categories',
        );
        await theCategoryPageOfIsOpenTitled(tester, 'heroes', 'Heroes');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets('''A featured comic opens its comic, once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheStore(tester);
      await iTapInTheSection(tester, 'Amber Crossing #1', 'featured');
      await theAppWasAskedToOpenComicTimes(tester, 501740, 1);
    }, tags: ['T-0056-AC3']);
    mcTestWidgets(
      '''A comic banner opens its comic, a search banner the search''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'New this week', 'banners');
        await theAppWasAskedToOpenComicTimes(tester, 500540, 1);
        await iTapInTheSection(tester, 'Amber season', 'banners');
        await theAppWasAskedToSearchFor(tester, 'amber');
        await theAppWasAskedToOpenTheCartTimes(tester, 0);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A category banner opens the category inside the store and names it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Heroes assemble', 'banners');
        await theCategoryPageOfIsOpenTitled(tester, 'heroes', 'Heroes');
        await theCategoryPageShowsTheFirstProductsOf(tester, 20, 'heroes');
        await theAppWasAskedToOpenNoComic(tester);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''A category opens inside the store, and the next page loads at the end of the list''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Cosmic', 'categories');
        await theCategoryPageOfIsOpenTitled(tester, 'cosmic', 'Cosmic');
        await theCategoryPageShowsTheFirstProductsOf(tester, 20, 'cosmic');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'GET /v1/store/categories/cosmic/products?offset=20',
        );
        await iScrollTheCategoryToTheEnd(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/store/categories/cosmic/products?offset=20&limit=20',
        );
        await theCategoryPageShowsTheFirstProductsOf(tester, 40, 'cosmic');
        await iTapOnTheCategoryPage(tester, 'Gale Chronicles #1');
        await theAppWasAskedToOpenComicTimes(tester, 500160, 1);
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets(
      '''Back from the category returns to the store, which keeps its sections''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Heroes', 'categories');
        await theCategoryPageOfIsOpenTitled(tester, 'heroes', 'Heroes');
        await iSwipeBack(tester);
        await theSectionIsReady(tester, 'categories');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/store/categories',
        );
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/store/deals');
      },
      tags: ['T-0056-AC3'],
    );
    mcTestWidgets('''The cart summary opens the cart''', (tester) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await hasOfProductInTheCart(tester, 'reader@mini-client.test', 1, 500060);
      await iOpenTheStore(tester);
      await iTapInTheSection(tester, 'View cart', 'cart');
      await theAppWasAskedToOpenTheCartTimes(tester, 1);
    }, tags: ['T-0056-AC3']);
    mcTestWidgets(
      '''The category's next page fails, the footer offers Retry, and Retry loads it (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStore(tester);
        await iTapInTheSection(tester, 'Cosmic', 'categories');
        await theCategoryPageShowsTheFirstProductsOf(tester, 20, 'cosmic');
        await theBackendFailsWith(
          tester,
          'GET /v1/store/categories/cosmic/products?offset=20',
          'server_error',
        );
        await iScrollTheCategoryToTheEnd(tester);
        await iSee(tester, 'More products could not be loaded.');
        await theBackendReceivedRequestsFor(
          tester,
          3,
          'GET /v1/store/categories/cosmic/products?offset=20&limit=20',
        );
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theBackendReceivedRequestsFor(
          tester,
          4,
          'GET /v1/store/categories/cosmic/products?offset=20&limit=20',
        );
        await theCategoryPageShowsTheFirstProductsOf(tester, 40, 'cosmic');
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''The category's first page fails with a full-page error, and Retry loads it (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/store/categories/heroes/products',
          'server_error',
        );
        await iOpenTheStoreAtCategory(tester, 'heroes');
        await iSee(tester, 'The products could not be loaded');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theCategoryPageShowsTheFirstProductsOf(tester, 20, 'heroes');
      },
      tags: ['T-0056-AC2'],
    );
    mcTestWidgets(
      '''With the flag off, no featured request even after Retry elsewhere and pull to refresh (Verifier round)''',
      (tester) async {
        await bddSetUp(tester);
        await theFlagIs(tester, 'store.home_featured', false);
        await theBackendFailsWith(
          tester,
          'GET /v1/store/deals',
          'server_error',
        );
        await iOpenTheStore(tester);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'deals');
        await iPullTheStoreToRefresh(tester);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'GET /v1/store/featured',
        );
        await theSectionsAre(
          tester,
          'Highlights, Deals, Categories, Your cart',
        );
      },
      tags: ['T-0056-AC1'],
    );
  });
}
