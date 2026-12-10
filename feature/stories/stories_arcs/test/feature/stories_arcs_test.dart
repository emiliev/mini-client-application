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

import './step/i_dont_see_the_arc_preview.dart';
import './step/i_open_the_arcs_list.dart';
import './step/i_scroll_the_arcs_list_until_i_see.dart';
import './step/i_scroll_the_arcs_list_until_the_next_page_loads.dart';
import './step/i_see_the_arc_preview_for.dart';
import './step/i_see_the_first_arcs_in_name_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_arc.dart';
import './step/the_arcs_list_keeps_its_scroll_position.dart';
import './step/the_arcs_list_shows_arcs.dart';

void main() {
  group('''Browse arcs''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.arcs');
    }

    mcTestWidgets('''The first page lists 20 arcs in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheArcsList(tester);
      await iSee(tester, 'Story arcs');
      await theBackendReceived(tester, 'GET /v1/arcs?offset=0&limit=20');
      await iSeeTheFirstArcsInNameOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-stories_arcs-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheArcsList(tester);
      await iScrollTheArcsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/arcs?offset=20&limit=20',
      );
      await theArcsListShowsArcs(tester, 40);
    }, tags: ['MC-stories_arcs-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheArcsList(tester);
      await iTap(tester, 'Ashen Chapter');
      await iSeeTheArcPreviewFor(tester, 'Ashen Chapter');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenArc(tester, 'Ashen Chapter');
    }, tags: ['MC-stories_arcs-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheArcsList(tester);
        await iScrollTheArcsListUntilISee(tester, 'Endless Run');
        await iTap(tester, 'Endless Run');
        await iSwipeBack(tester);
        await iDontSeeTheArcPreview(tester);
        await theArcsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-stories_arcs-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/arcs', 'server_error');
      await iOpenTheArcsList(tester);
      await iSee(tester, 'Arcs could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashen Arc');
    }, tags: ['MC-stories_arcs-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheArcsList(tester);
        await iTap(tester, 'Ashen Chapter');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-stories_arcs-06'],
    );
    mcTestWidgets(
      '''Tapping a arc previews that arc ('Ashen Chapter', 'Ashen Chapter')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheArcsList(tester);
        await iTap(tester, 'Ashen Chapter');
        await iSeeTheArcPreviewFor(tester, 'Ashen Chapter');
      },
      tags: ['MC-stories_arcs-08'],
    );
    mcTestWidgets(
      '''Tapping a arc previews that arc ('Ashen Cycle', 'Ashen Cycle')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheArcsList(tester);
        await iTap(tester, 'Ashen Cycle');
        await iSeeTheArcPreviewFor(tester, 'Ashen Cycle');
      },
      tags: ['MC-stories_arcs-08'],
    );
  });
}
