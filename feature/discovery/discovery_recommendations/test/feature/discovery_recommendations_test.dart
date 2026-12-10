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

import './step/i_dont_see_the_run_preview.dart';
import './step/i_open_the_runs_list.dart';
import './step/i_scroll_the_runs_list_until_i_see.dart';
import './step/i_scroll_the_runs_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_runs_in_title_order_with_their_bundled_art.dart';
import './step/i_see_the_run_preview_for.dart';
import './step/the_app_was_asked_to_open_run.dart';
import './step/the_runs_list_keeps_its_scroll_position.dart';
import './step/the_runs_list_shows_runs.dart';

void main() {
  group('''Browse runs''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.runs');
    }

    mcTestWidgets('''The first page lists 24 runs in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRunsList(tester);
      await iSee(tester, 'Recommended for you');
      await theBackendReceived(tester, 'GET /v1/runs?offset=0&limit=24');
      await iSeeTheFirstRunsInTitleOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-discovery_recommendations-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheRunsList(tester);
      await iScrollTheRunsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/runs?offset=24&limit=24',
      );
      await theRunsListShowsRuns(tester, 48);
    }, tags: ['MC-discovery_recommendations-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRunsList(tester);
      await iTap(tester, 'Lanternfall Chronicles');
      await iSeeTheRunPreviewFor(tester, 'Lanternfall Chronicles');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenRun(tester, 'Lanternfall Chronicles');
    }, tags: ['MC-discovery_recommendations-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRunsList(tester);
        await iScrollTheRunsListUntilISee(tester, 'Lanternmoor Tales');
        await iTap(tester, 'Lanternmoor Tales');
        await iSwipeBack(tester);
        await iDontSeeTheRunPreview(tester);
        await theRunsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-discovery_recommendations-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/runs', 'server_error');
      await iOpenTheRunsList(tester);
      await iSee(tester, 'Runs could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Lanternfall Adventures');
    }, tags: ['MC-discovery_recommendations-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheRunsList(tester);
        await iTap(tester, 'Lanternfall Chronicles');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-discovery_recommendations-06'],
    );
    mcTestWidgets(
      '''Tapping a run previews that run ('Lanternfall Diaries', 'Lanternfall Diaries')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRunsList(tester);
        await iTap(tester, 'Lanternfall Diaries');
        await iSeeTheRunPreviewFor(tester, 'Lanternfall Diaries');
      },
      tags: ['MC-discovery_recommendations-08'],
    );
    mcTestWidgets(
      '''Tapping a run previews that run ('Lanternfall Adventures', 'Lanternfall Adventures')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRunsList(tester);
        await iTap(tester, 'Lanternfall Adventures');
        await iSeeTheRunPreviewFor(tester, 'Lanternfall Adventures');
      },
      tags: ['MC-discovery_recommendations-08'],
    );
  });
}
