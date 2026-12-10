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

import './step/i_dont_see_the_download_preview.dart';
import './step/i_open_the_downloads_list.dart';
import './step/i_scroll_the_downloads_list_until_i_see.dart';
import './step/i_scroll_the_downloads_list_until_the_next_page_loads.dart';
import './step/i_see_the_download_preview_for.dart';
import './step/i_see_the_first_downloads_in_title_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_download.dart';
import './step/the_downloads_list_keeps_its_scroll_position.dart';
import './step/the_downloads_list_shows_downloads.dart';

void main() {
  group('''Browse downloads''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.downloads');
    }

    mcTestWidgets('''The first page lists 24 downloads in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheDownloadsList(tester);
      await iSee(tester, 'Downloads');
      await theBackendReceived(tester, 'GET /v1/downloads?offset=0&limit=24');
      await iSeeTheFirstDownloadsInTitleOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-offline_downloads-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheDownloadsList(tester);
      await iScrollTheDownloadsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/downloads?offset=24&limit=24',
      );
      await theDownloadsListShowsDownloads(tester, 48);
    }, tags: ['MC-offline_downloads-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheDownloadsList(tester);
      await iTap(tester, 'Lanternfall #1');
      await iSeeTheDownloadPreviewFor(tester, 'Lanternfall #1');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenDownload(tester, 'Lanternfall #1');
    }, tags: ['MC-offline_downloads-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheDownloadsList(tester);
        await iScrollTheDownloadsListUntilISee(tester, 'Ravenhollow #4');
        await iTap(tester, 'Ravenhollow #4');
        await iSwipeBack(tester);
        await iDontSeeTheDownloadPreview(tester);
        await theDownloadsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-offline_downloads-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/downloads', 'server_error');
      await iOpenTheDownloadsList(tester);
      await iSee(tester, 'Downloads could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Lanternfall #1');
    }, tags: ['MC-offline_downloads-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheDownloadsList(tester);
        await iTap(tester, 'Lanternfall #1');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-offline_downloads-06'],
    );
    mcTestWidgets(
      '''Tapping a download previews that download ('Lanternfall #4', 'Lanternfall #4')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheDownloadsList(tester);
        await iTap(tester, 'Lanternfall #4');
        await iSeeTheDownloadPreviewFor(tester, 'Lanternfall #4');
      },
      tags: ['MC-offline_downloads-08'],
    );
    mcTestWidgets(
      '''Tapping a download previews that download ('Lanternfall #3', 'Lanternfall #3')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheDownloadsList(tester);
        await iTap(tester, 'Lanternfall #3');
        await iSeeTheDownloadPreviewFor(tester, 'Lanternfall #3');
      },
      tags: ['MC-offline_downloads-08'],
    );
  });
}
