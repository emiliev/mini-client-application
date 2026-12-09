// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_explore.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/the_app_was_asked_to_open_team_times.dart';
import './step/the_discovery_explore_tap_was_tracked_with_section_kind_and_id.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';

void main() {
  group('''Explore''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.teams');
      await theBackendServes(tester, 'characters.locations');
      await theBackendServes(tester, 'comics.creators');
    }

    mcTestWidgets('''The sections show in order, each from its own request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheExplore(tester);
      await theSectionsAre(tester, 'Teams, Locations, Creators');
      await theSectionIsReady(tester, 'teams');
      await theSectionIsReady(tester, 'locations');
      await theSectionIsReady(tester, 'creators');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/teams');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/locations');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/creators');
    }, tags: ['MC-discovery_explore-01', 'smoke']);
    mcTestWidgets(
      '''A failing section shows its own error and Retry recovers only it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'teams.server_error');
        await iOpenTheExplore(tester);
        await onlyTheSectionShowsAnError(tester, 'teams');
        await theSectionWasViewedTimes(tester, 'teams', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'teams');
        await theSectionIsReady(tester, 'teams');
        await theSectionWasViewedTimes(tester, 'teams', 1);
      },
      tags: ['MC-discovery_explore-02'],
    );
    mcTestWidgets('''A tap hands the team over to the app, once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheExplore(tester);
      await iTapInTheSectionTwiceInQuickSuccession(
        tester,
        'Amber Brigade',
        'teams',
      );
      await theAppWasAskedToOpenTeamTimes(tester, 300000, 1);
      await theDiscoveryExploreTapWasTrackedWithSectionKindAndId(
        tester,
        'teams',
        'team',
        '300000',
      );
    }, tags: ['MC-discovery_explore-03']);
    mcTestWidgets('''In German the headers come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheExplore(tester);
      await theSectionsAre(tester, 'Teams, Orte, Kreative');
    }, tags: ['MC-discovery_explore-04']);
  });
}
