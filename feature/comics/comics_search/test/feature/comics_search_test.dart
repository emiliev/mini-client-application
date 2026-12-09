// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_search.dart';
import './step/i_open_the_search_again.dart';
import './step/i_scroll_the_results_until_the_next_page_loads.dart';
import './step/i_search_for_each_of.dart';
import './step/i_tap_the_result_twice_in_quick_succession.dart';
import './step/i_tap_the_sort_chip.dart';
import './step/the_app_was_asked_to_open_issue.dart';
import './step/the_facets_are_not_shown.dart';
import './step/the_recent_searches_are.dart';
import './step/the_sort_is_chosen.dart';

void main() {
  group('''Search issues by title''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.issues');
    }

    mcTestWidgets(
      '''Typing a prefix shows the matching issues in title order''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'as');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/issues');
        await theBackendReceived(
          tester,
          'GET /v1/issues?titleStartsWith=as&orderBy=title&offset=0&limit=24',
        );
        await iSee(tester, 'Ashgrove #1');
        await theSortIsChosen(tester, 'Title A–Z');
      },
      tags: ['MC-comics_search-01', 'smoke'],
    );
    mcTestWidgets('''A prefix nothing matches shows the empty state''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'zzzz');
      await iSee(tester, 'No issues found');
      await iSee(
        tester,
        'No issue’s title starts with “zzzz”. Check the spelling.',
      );
    }, tags: ['MC-comics_search-02']);
    mcTestWidgets('''A failed search explains the problem and retries''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/issues', 'server_error');
      await iOpenTheSearch(tester);
      await iType(tester, 'as');
      await iSee(tester, 'The search failed');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashgrove #1');
    }, tags: ['MC-comics_search-03']);
    mcTestWidgets(
      '''Scrolling to the end of the first page loads the second once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'as');
        await iScrollTheResultsUntilTheNextPageLoads(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/issues?titleStartsWith=as&orderBy=title&offset=24&limit=24',
        );
      },
      tags: ['MC-comics_search-04'],
    );
    mcTestWidgets(
      '''A sort chip searches the same query again from the first page''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'as');
        await iTapTheSortChip(tester, 'Title Z–A');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/issues?titleStartsWith=as&orderBy=-title&offset=0&limit=24',
        );
        await theSortIsChosen(tester, 'Title Z–A');
      },
      tags: ['MC-comics_search-05'],
    );
    mcTestWidgets(
      '''The recent searches keep what was found, and the facets wait for a query''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iSearchForEachOf(tester, 'as');
        await theAppFinishesWritingToStorage(tester);
        await iOpenTheSearchAgain(tester);
        await theRecentSearchesAre(tester, 'as');
        await theFacetsAreNotShown(tester);
      },
      tags: ['MC-comics_search-06'],
    );
    mcTestWidgets('''A double tap on a result hands it over once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'as');
      await iTapTheResultTwiceInQuickSuccession(tester, 'Ashgrove #11');
      await theAppWasAskedToOpenIssue(tester, 'Ashgrove #11');
    }, tags: ['MC-comics_search-07']);
    mcTestWidgets(
      '''A one-letter query sends nothing and shows the recent searches''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'a');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/issues');
        await theFacetsAreNotShown(tester);
      },
      tags: ['MC-comics_search-08'],
    );
  });
}
