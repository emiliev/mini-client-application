// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_reading_progress.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/the_app_was_asked_to_open_issue_times.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';
import './step/the_series_progress_tap_was_tracked_with_section_kind_and_id.dart';

void main() {
  group('''Reading progress''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.issues');
      await theBackendServes(tester, 'comics.runs');
      await theBackendServes(tester, 'comics.creators');
    }

    mcTestWidgets('''The sections show in order, each from its own request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingProgress(tester);
      await theSectionsAre(
        tester,
        'Continue reading, Series I follow, Creators',
      );
      await theSectionIsReady(tester, 'continue_reading');
      await theSectionIsReady(tester, 'following');
      await theSectionIsReady(tester, 'creators');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/issues');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/runs');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/creators');
    }, tags: ['MC-series_progress-01', 'smoke']);
    mcTestWidgets(
      '''A failing section shows its own error and Retry recovers only it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'runs.server_error');
        await iOpenTheReadingProgress(tester);
        await onlyTheSectionShowsAnError(tester, 'following');
        await theSectionWasViewedTimes(tester, 'following', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'following');
        await theSectionIsReady(tester, 'following');
        await theSectionWasViewedTimes(tester, 'following', 1);
      },
      tags: ['MC-series_progress-02'],
    );
    mcTestWidgets('''A tap hands the issue over to the app, once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingProgress(tester);
      await iTapInTheSectionTwiceInQuickSuccession(
        tester,
        'Ashgrove #1',
        'continue_reading',
      );
      await theAppWasAskedToOpenIssueTimes(tester, 390000, 1);
      await theSeriesProgressTapWasTrackedWithSectionKindAndId(
        tester,
        'continue_reading',
        'issue',
        '390000',
      );
    }, tags: ['MC-series_progress-03']);
    mcTestWidgets('''In German the headers come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheReadingProgress(tester);
      await theSectionsAre(tester, 'Weiterlesen, Gefolgte Serien, Kreative');
    }, tags: ['MC-series_progress-04']);
  });
}
