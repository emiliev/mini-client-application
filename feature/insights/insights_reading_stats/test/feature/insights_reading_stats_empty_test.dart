// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_reading_stats.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';

void main() {
  group('''A section with nothing to show''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.visits_empty');
      await theBackendServes(tester, 'library.downloads');
      await theBackendServes(tester, 'library.volumes');
    }

    mcTestWidgets('''An empty section says so and the others still show''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingStats(tester);
      await theSectionShows(tester, 'recent', 'No visits right now.');
      await theSectionIsReady(tester, 'downloads');
      await theSectionIsReady(tester, 'collection');
    }, tags: ['MC-insights_reading_stats-05']);
  });
}
