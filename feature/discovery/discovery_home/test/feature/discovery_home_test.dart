// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_discover.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/the_app_was_asked_to_open_issue_times.dart';
import './step/the_discovery_home_tap_was_tracked_with_section_kind_and_id.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';

void main() {
  group('''Discover''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'events.events');
      await theBackendServes(tester, 'comics.issues');
      await theBackendServes(tester, 'editorial.articles');
    }

    mcTestWidgets('''The sections show in order, each from its own request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheDiscover(tester);
      await theSectionsAre(tester, 'Crossover events, New issues, Latest news');
      await theSectionIsReady(tester, 'events');
      await theSectionIsReady(tester, 'issues');
      await theSectionIsReady(tester, 'news');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/events');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/issues');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/articles');
    }, tags: ['MC-discovery_home-01', 'smoke']);
    mcTestWidgets(
      '''A failing section shows its own error and Retry recovers only it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'events.server_error');
        await iOpenTheDiscover(tester);
        await onlyTheSectionShowsAnError(tester, 'events');
        await theSectionWasViewedTimes(tester, 'events', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'events');
        await theSectionIsReady(tester, 'events');
        await theSectionWasViewedTimes(tester, 'events', 1);
      },
      tags: ['MC-discovery_home-02'],
    );
    mcTestWidgets('''A tap hands the issue over to the app, once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheDiscover(tester);
      await iTapInTheSectionTwiceInQuickSuccession(
        tester,
        'Ashgrove #1',
        'issues',
      );
      await theAppWasAskedToOpenIssueTimes(tester, 390000, 1);
      await theDiscoveryHomeTapWasTrackedWithSectionKindAndId(
        tester,
        'issues',
        'issue',
        '390000',
      );
    }, tags: ['MC-discovery_home-03']);
    mcTestWidgets('''In German the headers come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheDiscover(tester);
      await theSectionsAre(
        tester,
        'Crossover-Ereignisse, Neue Ausgaben, Neueste Nachrichten',
      );
    }, tags: ['MC-discovery_home-04']);
  });
}
