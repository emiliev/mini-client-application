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

import './step/i_dont_see_the_favourite_preview.dart';
import './step/i_open_the_favourites_list.dart';
import './step/i_scroll_the_favourites_list_until_i_see.dart';
import './step/i_scroll_the_favourites_list_until_the_next_page_loads.dart';
import './step/i_see_the_favourite_preview_for.dart';
import './step/i_see_the_first_favourites_in_title_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_favourite.dart';
import './step/the_favourites_list_keeps_its_scroll_position.dart';
import './step/the_favourites_list_shows_favourites.dart';

void main() {
  group('''Browse favourites''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.favourites');
    }

    mcTestWidgets('''The first page lists 20 favourites in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheFavouritesList(tester);
      await iSee(tester, 'Favourites');
      await theBackendReceived(tester, 'GET /v1/favourites?offset=0&limit=20');
      await iSeeTheFirstFavouritesInTitleOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-library_favourites-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheFavouritesList(tester);
      await iScrollTheFavouritesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/favourites?offset=20&limit=20',
      );
      await theFavouritesListShowsFavourites(tester, 40);
    }, tags: ['MC-library_favourites-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheFavouritesList(tester);
      await iTap(tester, 'Amber Legend');
      await iSeeTheFavouritePreviewFor(tester, 'Amber Legend');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenFavourite(tester, 'Amber Legend');
    }, tags: ['MC-library_favourites-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheFavouritesList(tester);
        await iScrollTheFavouritesListUntilISee(tester, 'Dusk Signal');
        await iTap(tester, 'Dusk Signal');
        await iSwipeBack(tester);
        await iDontSeeTheFavouritePreview(tester);
        await theFavouritesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-library_favourites-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/favourites', 'server_error');
      await iOpenTheFavouritesList(tester);
      await iSee(tester, 'Favourites could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Amber Ballad');
    }, tags: ['MC-library_favourites-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheFavouritesList(tester);
        await iTap(tester, 'Amber Legend');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-library_favourites-06'],
    );
    mcTestWidgets(
      '''Tapping a favourite previews that favourite ('Amber Legend', 'Amber Legend')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheFavouritesList(tester);
        await iTap(tester, 'Amber Legend');
        await iSeeTheFavouritePreviewFor(tester, 'Amber Legend');
      },
      tags: ['MC-library_favourites-08'],
    );
    mcTestWidgets(
      '''Tapping a favourite previews that favourite ('Amber Chronicle', 'Amber Chronicle')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheFavouritesList(tester);
        await iTap(tester, 'Amber Chronicle');
        await iSeeTheFavouritePreviewFor(tester, 'Amber Chronicle');
      },
      tags: ['MC-library_favourites-08'],
    );
  });
}
