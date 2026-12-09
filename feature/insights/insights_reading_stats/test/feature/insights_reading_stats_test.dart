// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_reading_stats.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/the_app_was_asked_to_open_download_times.dart';
import './step/the_insights_reading_stats_tap_was_tracked_with_section_kind_and_id.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';

void main() {
  group('''Reading stats''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.visits');
      await theBackendServes(tester, 'library.downloads');
      await theBackendServes(tester, 'library.volumes');
    }

    mcTestWidgets('''The sections show in order, each from its own request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingStats(tester);
      await theSectionsAre(tester, 'Recently read, Downloads, My collection');
      await theSectionIsReady(tester, 'recent');
      await theSectionIsReady(tester, 'downloads');
      await theSectionIsReady(tester, 'collection');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/visits');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/downloads');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/volumes');
    }, tags: ['MC-insights_reading_stats-01', 'smoke']);
    mcTestWidgets(
      '''A failing section shows its own error and Retry recovers only it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'visits.server_error');
        await iOpenTheReadingStats(tester);
        await onlyTheSectionShowsAnError(tester, 'recent');
        await theSectionWasViewedTimes(tester, 'recent', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'recent');
        await theSectionIsReady(tester, 'recent');
        await theSectionWasViewedTimes(tester, 'recent', 1);
      },
      tags: ['MC-insights_reading_stats-02'],
    );
    mcTestWidgets('''A tap hands the download over to the app, once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingStats(tester);
      await iTapInTheSectionTwiceInQuickSuccession(
        tester,
        'Lanternfall #1',
        'downloads',
      );
      await theAppWasAskedToOpenDownloadTimes(tester, 500000, 1);
      await theInsightsReadingStatsTapWasTrackedWithSectionKindAndId(
        tester,
        'downloads',
        'download',
        '500000',
      );
    }, tags: ['MC-insights_reading_stats-03']);
    mcTestWidgets('''In German the headers come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheReadingStats(tester);
      await theSectionsAre(
        tester,
        'Zuletzt gelesen, Downloads, Meine Sammlung',
      );
    }, tags: ['MC-insights_reading_stats-04']);
  });
}
