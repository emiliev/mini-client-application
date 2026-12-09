// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_my_profile.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';

void main() {
  group('''A section with nothing to show''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.teams');
      await theBackendServes(tester, 'characters.locations');
      await theBackendServes(tester, 'comics.creators_empty');
    }

    mcTestWidgets('''An empty section says so and the others still show''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheMyProfile(tester);
      await theSectionShows(tester, 'creators', 'No creators right now.');
      await theSectionIsReady(tester, 'teams');
      await theSectionIsReady(tester, 'places');
    }, tags: ['MC-profile_overview-05']);
  });
}
