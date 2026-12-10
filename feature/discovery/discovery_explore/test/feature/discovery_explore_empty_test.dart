// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_explore.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';

void main() {
  group('''A section with nothing to show''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.teams');
      await theBackendServes(tester, 'characters.locations_empty');
      await theBackendServes(tester, 'comics.creators');
    }

    mcTestWidgets('''An empty section says so and the others still show''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheExplore(tester);
      await theSectionShows(tester, 'locations', 'No locations right now.');
      await theSectionIsReady(tester, 'teams');
      await theSectionIsReady(tester, 'creators');
    }, tags: ['MC-discovery_explore-05']);
  });
}
