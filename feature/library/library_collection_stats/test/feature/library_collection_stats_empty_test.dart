// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_collection_stats.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';

void main() {
  group('''A section with nothing to show''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.volumes');
      await theBackendServes(tester, 'library.shelves');
      await theBackendServes(tester, 'library.favourites_empty');
    }

    mcTestWidgets('''An empty section says so and the others still show''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCollectionStats(tester);
      await theSectionShows(tester, 'favourites', 'No favourites right now.');
      await theSectionIsReady(tester, 'owned');
      await theSectionIsReady(tester, 'shelves');
    }, tags: ['MC-library_collection_stats-05']);
  });
}
