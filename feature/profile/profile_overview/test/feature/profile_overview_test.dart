// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_my_profile.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/the_app_was_asked_to_open_creator_times.dart';
import './step/the_profile_overview_tap_was_tracked_with_section_kind_and_id.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';

void main() {
  group('''My profile''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.teams');
      await theBackendServes(tester, 'characters.locations');
      await theBackendServes(tester, 'comics.creators');
    }

    mcTestWidgets('''The sections show in order, each from its own request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheMyProfile(tester);
      await theSectionsAre(
        tester,
        'Favourite teams, Places visited, Creators I follow',
      );
      await theSectionIsReady(tester, 'teams');
      await theSectionIsReady(tester, 'places');
      await theSectionIsReady(tester, 'creators');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/teams');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/locations');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/creators');
    }, tags: ['MC-profile_overview-01', 'smoke']);
    mcTestWidgets(
      '''A failing section shows its own error and Retry recovers only it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'locations.server_error');
        await iOpenTheMyProfile(tester);
        await onlyTheSectionShowsAnError(tester, 'places');
        await theSectionWasViewedTimes(tester, 'places', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'places');
        await theSectionIsReady(tester, 'places');
        await theSectionWasViewedTimes(tester, 'places', 1);
      },
      tags: ['MC-profile_overview-02'],
    );
    mcTestWidgets('''A tap hands the creator over to the app, once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheMyProfile(tester);
      await iTapInTheSectionTwiceInQuickSuccession(
        tester,
        'Ada Ashdown',
        'creators',
      );
      await theAppWasAskedToOpenCreatorTimes(tester, 320000, 1);
      await theProfileOverviewTapWasTrackedWithSectionKindAndId(
        tester,
        'creators',
        'creator',
        '320000',
      );
    }, tags: ['MC-profile_overview-03']);
    mcTestWidgets('''In German the headers come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheMyProfile(tester);
      await theSectionsAre(
        tester,
        'Lieblingsteams, Besuchte Orte, Gefolgte Kreative',
      );
    }, tags: ['MC-profile_overview-04']);
  });
}
