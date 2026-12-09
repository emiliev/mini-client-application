// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/the_screen_was_tracked.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/the_field_reads.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/milliseconds_pass.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_search.dart';
import './step/i_open_the_search_for.dart';
import './step/i_open_the_search_for_without_waiting.dart';
import './step/no_team_is_chosen.dart';
import './step/the_facets_are_not_shown.dart';
import './step/the_results_show_the_first_characters_for.dart';
import './step/the_sort_is_chosen.dart';

void main() {
  group('''Search characters by name''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets(
      '''Typing a prefix shows the matching characters, sorted by name, with their art''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi&orderBy=name&offset=0&limit=30',
        );
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
        await theSortIsChosen(tester, 'Name A–Z');
        await noTeamIsChosen(tester);
      },
      tags: ['T-0071-AC1', 'smoke'],
    );
    mcTestWidgets('''The prefix matches in any case and is trimmed''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, '  SPIRE w ');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=SPIRE%20w',
      );
      await theResultsShowTheFirstCharactersFor(tester, 4, 'spire w');
    }, tags: ['T-0071-AC1']);
    mcTestWidgets('''A prefix nothing matches shows the empty state''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'zzzz');
      await iSee(tester, 'No characters found');
      await iSee(
        tester,
        'No character’s name starts with “zzzz”. Check the spelling or try another name.',
      );
      await iDontSee(tester, 'Retry');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=zzzz',
      );
      await iSee(tester, 'Name A–Z');
    }, tags: ['T-0071-AC1']);
    mcTestWidgets('''Clearing the field shows the recent searches again''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iSee(tester, 'Spindle Alchemist');
      await iType(tester, '');
      await iDontSee(tester, 'Spindle Alchemist');
      await iSee(tester, 'Search for characters by the start of their name.');
      await theFacetsAreNotShown(tester);
    }, tags: ['T-0071-AC1']);
    mcTestWidgets('''The screen is named characters_search''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await theScreenWasTracked(tester, 'characters_search');
    }, tags: ['T-0071-AC1']);
    mcTestWidgets('''A search opened with a query searches it at once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearchForWithoutWaiting(tester, 'spi');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=spi',
      );
      await theFieldReads(tester, 'spi');
      await millisecondsPass(tester, 0);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=spi',
      );
      await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
    }, tags: ['T-0071-AC1']);
    mcTestWidgets(
      '''A search opened with a blank query opens on the recent searches''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearchFor(tester, '  ');
        await iSee(tester, 'Search for characters by the start of their name.');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/characters');
        await theFacetsAreNotShown(tester);
      },
      tags: ['T-0071-AC1'],
    );
    mcTestWidgets(
      '''A linked query is trimmed: the field and the search use the same text''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearchForWithoutWaiting(tester, ' spi ');
        await theFieldReads(tester, 'spi');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?nameStartsWith=spi',
        );
        await millisecondsPass(tester, 0);
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
      },
      tags: ['T-0071-AC1'],
    );
  });
}
