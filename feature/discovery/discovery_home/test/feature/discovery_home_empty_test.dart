// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_discover.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';

void main() {
  group('''A section with nothing to show''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'events.events');
      await theBackendServes(tester, 'comics.issues_empty');
      await theBackendServes(tester, 'editorial.articles');
    }

    mcTestWidgets('''An empty section says so and the others still show''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheDiscover(tester);
      await theSectionShows(tester, 'issues', 'No issues right now.');
      await theSectionIsReady(tester, 'events');
      await theSectionIsReady(tester, 'news');
    }, tags: ['MC-discovery_home-05']);
  });
}
