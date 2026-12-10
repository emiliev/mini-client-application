// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_collection_stats.dart';
import './step/i_tap_in_the_section_twice_in_quick_succession.dart';
import './step/i_tap_retry_in_the_section.dart';
import './step/only_the_section_shows_an_error.dart';
import './step/the_app_was_asked_to_open_favourite_times.dart';
import './step/the_library_collection_stats_tap_was_tracked_with_section_kind_and_id.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_was_viewed_times.dart';
import './step/the_sections_are.dart';

void main() {
  group('''Collection stats''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.volumes');
      await theBackendServes(tester, 'library.shelves');
      await theBackendServes(tester, 'library.favourites');
    }

    mcTestWidgets('''The sections show in order, each from its own request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCollectionStats(tester);
      await theSectionsAre(tester, 'Owned volumes, Reading lists, Favourites');
      await theSectionIsReady(tester, 'owned');
      await theSectionIsReady(tester, 'shelves');
      await theSectionIsReady(tester, 'favourites');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/volumes');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/shelves');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/favourites');
    }, tags: ['MC-library_collection_stats-01', 'smoke']);
    mcTestWidgets(
      '''A failing section shows its own error and Retry recovers only it''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'favourites.server_error');
        await iOpenTheCollectionStats(tester);
        await onlyTheSectionShowsAnError(tester, 'favourites');
        await theSectionWasViewedTimes(tester, 'favourites', 0);
        await theBackendRecovers(tester);
        await iTapRetryInTheSection(tester, 'favourites');
        await theSectionIsReady(tester, 'favourites');
        await theSectionWasViewedTimes(tester, 'favourites', 1);
      },
      tags: ['MC-library_collection_stats-02'],
    );
    mcTestWidgets('''A tap hands the favourite over to the app, once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCollectionStats(tester);
      await iTapInTheSectionTwiceInQuickSuccession(
        tester,
        'Amber Ballad',
        'favourites',
      );
      await theAppWasAskedToOpenFavouriteTimes(tester, 460000, 1);
      await theLibraryCollectionStatsTapWasTrackedWithSectionKindAndId(
        tester,
        'favourites',
        'favourite',
        '460000',
      );
    }, tags: ['MC-library_collection_stats-03']);
    mcTestWidgets('''In German the headers come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheCollectionStats(tester);
      await theSectionsAre(tester, 'Eigene Bände, Leselisten, Favoriten');
    }, tags: ['MC-library_collection_stats-04']);
  });
}
