// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/errors_were_reported.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_search.dart';
import './step/i_scroll_the_results_to_the_end.dart';
import './step/i_scroll_the_results_until_the_next_page_loads.dart';
import './step/i_tap_the_sort_chip.dart';
import './step/i_tap_the_team_chip.dart';
import './step/no_team_is_chosen.dart';
import './step/the_results_show_the_first_characters_for.dart';
import './step/the_results_show_the_first_characters_for_of_team.dart';
import './step/the_results_show_the_first_characters_for_of_team_sorted_by.dart';
import './step/the_results_show_the_first_characters_for_sorted_by.dart';
import './step/the_sort_is_chosen.dart';
import './step/the_team_is_chosen.dart';

void main() {
  group('''Sort, narrow and page the matches''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets(
      '''A sort change sends one request and shows that order from the top ('Name Z–A', -name)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await theSortIsChosen(tester, 'Name A–Z');
        await iTapTheSortChip(tester, 'Name Z–A');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?nameStartsWith=amber&orderBy=-name&offset=0&limit=30',
        );
        await theSortIsChosen(tester, 'Name Z–A');
        await theResultsShowTheFirstCharactersForSortedBy(
          tester,
          30,
          'amber',
          '-name',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A sort change sends one request and shows that order from the top ('Recently updated', -modified)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await theSortIsChosen(tester, 'Name A–Z');
        await iTapTheSortChip(tester, 'Recently updated');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?nameStartsWith=amber&orderBy=-modified&offset=0&limit=30',
        );
        await theSortIsChosen(tester, 'Recently updated');
        await theResultsShowTheFirstCharactersForSortedBy(
          tester,
          30,
          'amber',
          '-modified',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A sort change sends one request and shows that order from the top ('Least recently updated', modified)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await theSortIsChosen(tester, 'Name A–Z');
        await iTapTheSortChip(tester, 'Least recently updated');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?nameStartsWith=amber&orderBy=modified&offset=0&limit=30',
        );
        await theSortIsChosen(tester, 'Least recently updated');
        await theResultsShowTheFirstCharactersForSortedBy(
          tester,
          30,
          'amber',
          'modified',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''Sorting again by the first order sends one request for it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await iTapTheSortChip(tester, 'Name Z–A');
        await iTapTheSortChip(tester, 'Name A–Z');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/characters?orderBy=name',
        );
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?orderBy=-name',
        );
        await theResultsShowTheFirstCharactersFor(tester, 30, 'amber');
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets('''A sort change starts the paging over''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'amber');
      await iScrollTheResultsUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=amber&orderBy=name&offset=30&limit=30',
      );
      await iTapTheSortChip(tester, 'Name Z–A');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?orderBy=-name&offset=0',
      );
      await theBackendReceivedRequestsFor(
        tester,
        0,
        'GET /v1/characters?orderBy=-name&offset=30',
      );
      await theBackendReceivedRequestsFor(tester, 3, 'GET /v1/characters');
      await theResultsShowTheFirstCharactersForSortedBy(
        tester,
        30,
        'amber',
        '-name',
      );
    }, tags: ['T-0071-AC3']);
    mcTestWidgets(
      '''A team keeps only its characters, and choosing it again lets every team show''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await iTapTheTeamChip(tester, 'Harbor Watch');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?nameStartsWith=amber&orderBy=name&team=harbor-watch&offset=0&limit=30',
        );
        await theTeamIsChosen(tester, 'Harbor Watch');
        await theResultsShowTheFirstCharactersForOfTeam(
          tester,
          8,
          'amber',
          'Harbor Watch',
        );
        await iTapTheTeamChip(tester, 'Harbor Watch');
        await noTeamIsChosen(tester);
        await theBackendReceivedRequestsFor(tester, 3, 'GET /v1/characters');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?team=harbor-watch',
        );
        await theResultsShowTheFirstCharactersFor(tester, 30, 'amber');
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets('''A team and a sort combine''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iTapTheTeamChip(tester, 'The Undertow');
      await iTapTheSortChip(tester, 'Name Z–A');
      await theBackendReceived(
        tester,
        'GET /v1/characters?nameStartsWith=spi&orderBy=-name&team=the-undertow&offset=0',
      );
      await theResultsShowTheFirstCharactersForOfTeamSortedBy(
        tester,
        13,
        'spi',
        'The Undertow',
        '-name',
      );
    }, tags: ['T-0071-AC3']);
    mcTestWidgets(
      '''A team nobody in the matches belongs to says so, and its chip brings the matches back''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'ember');
        await iTapTheTeamChip(tester, 'Harbor Watch');
        await iSee(tester, 'No characters found');
        await iSee(
          tester,
          'No character of Harbor Watch has a name that starts with “ember”. Try another team or name.',
        );
        await theTeamIsChosen(tester, 'Harbor Watch');
        await iTapTheTeamChip(tester, 'Harbor Watch');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'ember');
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets('''The chosen facets stay for the next query''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'amber');
      await iTapTheSortChip(tester, 'Name Z–A');
      await iTapTheTeamChip(tester, 'Harbor Watch');
      await iType(tester, 'brass');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=brass&orderBy=-name&team=harbor-watch&offset=0',
      );
      await theResultsShowTheFirstCharactersForOfTeamSortedBy(
        tester,
        5,
        'brass',
        'Harbor Watch',
        '-name',
      );
      await theSortIsChosen(tester, 'Name Z–A');
      await theTeamIsChosen(tester, 'Harbor Watch');
    }, tags: ['T-0071-AC3']);
    mcTestWidgets(
      '''Scrolling to the end of a page loads the next one, once, and the last page ends the list''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await iScrollTheResultsToTheEnd(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?nameStartsWith=amber&orderBy=name&offset=30&limit=30',
        );
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
        await theResultsShowTheFirstCharactersFor(tester, 38, 'amber');
        await iScrollTheResultsToTheEnd(tester);
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets('''A short list asks for no further page''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spire w');
      await iScrollTheResultsToTheEnd(tester);
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
      await theResultsShowTheFirstCharactersFor(tester, 4, 'spire w');
    }, tags: ['T-0071-AC3']);
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('server_error', 'The server had a problem. Please try again later.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'server_error');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await errorsWereReported(tester, 1);
        await iSee(tester, 'Name A–Z');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
        await iDontSee(tester, 'The search failed');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi&orderBy=name&offset=0&limit=30',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('timeout', 'The request took too long. Please try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'timeout');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'The request took too long. Please try again.');
        await errorsWereReported(tester, 1);
        await iSee(tester, 'Name A–Z');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
        await iDontSee(tester, 'The search failed');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi&orderBy=name&offset=0&limit=30',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('offline', 'No connection. Check your network and try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'offline');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'No connection. Check your network and try again.');
        await errorsWereReported(tester, 1);
        await iSee(tester, 'Name A–Z');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
        await iDontSee(tester, 'The search failed');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi&orderBy=name&offset=0&limit=30',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('malformed', 'Something went wrong.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'malformed');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'Something went wrong.');
        await errorsWereReported(tester, 1);
        await iSee(tester, 'Name A–Z');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
        await iDontSee(tester, 'The search failed');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi&orderBy=name&offset=0&limit=30',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets('''A double Retry sends one request''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/characters', 'malformed');
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iSee(tester, 'The search failed');
      await theBackendRecovers(tester);
      await iTapTwiceInQuickSuccession(tester, 'Retry');
      await theBackendReceivedRequestsFor(
        tester,
        2,
        'GET /v1/characters?nameStartsWith=spi&offset=0',
      );
      await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
    }, tags: ['T-0071-AC3']);
    mcTestWidgets(
      '''A failed second page keeps the loaded characters and offers Retry''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters?offset=30',
          'server_error',
        );
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await iScrollTheResultsToTheEnd(tester);
        await iSee(tester, 'Could not load more characters.');
        await iSee(tester, 'Retry');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theResultsShowTheFirstCharactersFor(tester, 38, 'amber');
        await iDontSee(tester, 'Could not load more characters.');
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A failed facet change shows the failure, and Retry brings that order back''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await theBackendFailsWith(
          tester,
          'GET /v1/characters?orderBy=-name',
          'server_error',
        );
        await iTapTheSortChip(tester, 'Name Z–A');
        await iSee(tester, 'The search failed');
        await theSortIsChosen(tester, 'Name Z–A');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theResultsShowTheFirstCharactersForSortedBy(
          tester,
          30,
          'amber',
          '-name',
        );
      },
      tags: ['T-0071-AC3'],
    );
  });
}
