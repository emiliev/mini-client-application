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

import './step/i_dont_see_the_volume_preview.dart';
import './step/i_open_the_volumes_list.dart';
import './step/i_scroll_the_volumes_list_until_i_see.dart';
import './step/i_scroll_the_volumes_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_volumes_in_title_order_with_their_bundled_art.dart';
import './step/i_see_the_volume_preview_for.dart';
import './step/the_app_was_asked_to_open_volume.dart';
import './step/the_volumes_list_keeps_its_scroll_position.dart';
import './step/the_volumes_list_shows_volumes.dart';

void main() {
  group('''Browse volumes''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.volumes');
    }

    mcTestWidgets('''The first page lists 20 volumes in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheVolumesList(tester);
      await iSee(tester, 'My collection');
      await theBackendReceived(tester, 'GET /v1/volumes?offset=0&limit=20');
      await iSeeTheFirstVolumesInTitleOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-library_collections-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheVolumesList(tester);
      await iScrollTheVolumesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/volumes?offset=20&limit=20',
      );
      await theVolumesListShowsVolumes(tester, 40);
    }, tags: ['MC-library_collections-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheVolumesList(tester);
      await iTap(tester, 'Ashgrove Vol. 1');
      await iSeeTheVolumePreviewFor(tester, 'Ashgrove Vol. 1');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenVolume(tester, 'Ashgrove Vol. 1');
    }, tags: ['MC-library_collections-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheVolumesList(tester);
        await iScrollTheVolumesListUntilISee(tester, 'Driftwood Vol. 8');
        await iTap(tester, 'Driftwood Vol. 8');
        await iSwipeBack(tester);
        await iDontSeeTheVolumePreview(tester);
        await theVolumesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-library_collections-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/volumes', 'server_error');
      await iOpenTheVolumesList(tester);
      await iSee(tester, 'Volumes could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashgrove Vol. 1');
    }, tags: ['MC-library_collections-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheVolumesList(tester);
        await iTap(tester, 'Ashgrove Vol. 1');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-library_collections-06'],
    );
    mcTestWidgets(
      '''Tapping a volume previews that volume ('Ashgrove Vol. 1', 'Ashgrove Vol. 1')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheVolumesList(tester);
        await iTap(tester, 'Ashgrove Vol. 1');
        await iSeeTheVolumePreviewFor(tester, 'Ashgrove Vol. 1');
      },
      tags: ['MC-library_collections-08'],
    );
    mcTestWidgets(
      '''Tapping a volume previews that volume ('Ashgrove Vol. 2', 'Ashgrove Vol. 2')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheVolumesList(tester);
        await iTap(tester, 'Ashgrove Vol. 2');
        await iSeeTheVolumePreviewFor(tester, 'Ashgrove Vol. 2');
      },
      tags: ['MC-library_collections-08'],
    );
  });
}
