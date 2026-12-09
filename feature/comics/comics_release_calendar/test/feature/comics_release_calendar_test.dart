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

import './step/i_dont_see_the_release_preview.dart';
import './step/i_open_the_releases_list.dart';
import './step/i_scroll_the_releases_list_until_i_see.dart';
import './step/i_scroll_the_releases_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_releases_in_title_order_with_their_bundled_art.dart';
import './step/i_see_the_release_preview_for.dart';
import './step/the_app_was_asked_to_open_release.dart';
import './step/the_releases_list_keeps_its_scroll_position.dart';
import './step/the_releases_list_shows_releases.dart';

void main() {
  group('''Browse releases''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.releases');
    }

    mcTestWidgets('''The first page lists 24 releases in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReleasesList(tester);
      await iSee(tester, 'Release calendar');
      await theBackendReceived(tester, 'GET /v1/releases?offset=0&limit=24');
      await iSeeTheFirstReleasesInTitleOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-comics_release_calendar-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheReleasesList(tester);
      await iScrollTheReleasesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/releases?offset=24&limit=24',
      );
      await theReleasesListShowsReleases(tester, 48);
    }, tags: ['MC-comics_release_calendar-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReleasesList(tester);
      await iTap(tester, 'April week 1');
      await iSeeTheReleasePreviewFor(tester, 'April week 1');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenRelease(tester, 'April week 1');
    }, tags: ['MC-comics_release_calendar-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReleasesList(tester);
        await iScrollTheReleasesListUntilISee(tester, 'June week 2');
        await iTap(tester, 'June week 2');
        await iSwipeBack(tester);
        await iDontSeeTheReleasePreview(tester);
        await theReleasesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-comics_release_calendar-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/releases', 'server_error');
      await iOpenTheReleasesList(tester);
      await iSee(tester, 'Releases could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'April week 1');
    }, tags: ['MC-comics_release_calendar-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheReleasesList(tester);
        await iTap(tester, 'April week 1');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-comics_release_calendar-06'],
    );
    mcTestWidgets(
      '''Tapping a release previews that release ('April week 2', 'April week 2')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReleasesList(tester);
        await iTap(tester, 'April week 2');
        await iSeeTheReleasePreviewFor(tester, 'April week 2');
      },
      tags: ['MC-comics_release_calendar-08'],
    );
    mcTestWidgets(
      '''Tapping a release previews that release ('April week 4', 'April week 4')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReleasesList(tester);
        await iTap(tester, 'April week 4');
        await iSeeTheReleasePreviewFor(tester, 'April week 4');
      },
      tags: ['MC-comics_release_calendar-08'],
    );
  });
}
