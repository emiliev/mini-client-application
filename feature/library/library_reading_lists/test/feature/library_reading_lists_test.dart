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

import './step/i_dont_see_the_shelf_preview.dart';
import './step/i_open_the_shelves_list.dart';
import './step/i_scroll_the_shelves_list_until_i_see.dart';
import './step/i_scroll_the_shelves_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_shelves_in_name_order_with_their_bundled_art.dart';
import './step/i_see_the_shelf_preview_for.dart';
import './step/the_app_was_asked_to_open_shelf.dart';
import './step/the_shelves_list_keeps_its_scroll_position.dart';
import './step/the_shelves_list_shows_shelves.dart';

void main() {
  group('''Browse shelves''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.shelves');
    }

    mcTestWidgets('''The first page lists 24 shelves in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheShelvesList(tester);
      await iSee(tester, 'Reading lists');
      await theBackendReceived(tester, 'GET /v1/shelves?offset=0&limit=24');
      await iSeeTheFirstShelvesInNameOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-library_reading_lists-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheShelvesList(tester);
      await iScrollTheShelvesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/shelves?offset=24&limit=24',
      );
      await theShelvesListShowsShelves(tester, 48);
    }, tags: ['MC-library_reading_lists-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheShelvesList(tester);
      await iTap(tester, 'Bedtime favourites');
      await iSeeTheShelfPreviewFor(tester, 'Bedtime favourites');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenShelf(tester, 'Bedtime favourites');
    }, tags: ['MC-library_reading_lists-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheShelvesList(tester);
        await iScrollTheShelvesListUntilISee(tester, 'Sunday reads');
        await iTap(tester, 'Sunday reads');
        await iSwipeBack(tester);
        await iDontSeeTheShelfPreview(tester);
        await theShelvesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-library_reading_lists-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/shelves', 'server_error');
      await iOpenTheShelvesList(tester);
      await iSee(tester, 'Shelves could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Bedtime classics');
    }, tags: ['MC-library_reading_lists-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheShelvesList(tester);
        await iTap(tester, 'Bedtime favourites');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-library_reading_lists-06'],
    );
    mcTestWidgets(
      '''Tapping a shelf previews that shelf ('Bedtime picks', 'Bedtime picks')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheShelvesList(tester);
        await iTap(tester, 'Bedtime picks');
        await iSeeTheShelfPreviewFor(tester, 'Bedtime picks');
      },
      tags: ['MC-library_reading_lists-08'],
    );
    mcTestWidgets(
      '''Tapping a shelf previews that shelf ('Bedtime classics', 'Bedtime classics')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheShelvesList(tester);
        await iTap(tester, 'Bedtime classics');
        await iSeeTheShelfPreviewFor(tester, 'Bedtime classics');
      },
      tags: ['MC-library_reading_lists-08'],
    );
  });
}
