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
import './step/the_app_was_asked_to_open_story.dart';
import './step/the_facets_are_not_shown.dart';
import './step/the_recent_searches_are.dart';
import './step/the_sort_is_chosen.dart';

void main() {
  group('''Search stories by title''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.stories');
    }

    mcTestWidgets(
      '''Typing a prefix shows the matching stories in title order''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'th');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/stories');
        await theBackendReceived(
          tester,
          'GET /v1/stories?titleStartsWith=th&orderBy=title&offset=0&limit=20',
        );
        await iSee(tester, 'The Glass Bargain');
        await theSortIsChosen(tester, 'Title A–Z');
      },
      tags: ['MC-stories_search-01', 'smoke'],
    );
    mcTestWidgets('''A prefix nothing matches shows the empty state''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'zzzz');
      await iSee(tester, 'No stories found');
      await iSee(
        tester,
        'No story’s title starts with “zzzz”. Check the spelling.',
      );
    }, tags: ['MC-stories_search-02']);
    mcTestWidgets('''A failed search explains the problem and retries''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/stories', 'server_error');
      await iOpenTheSearch(tester);
      await iType(tester, 'th');
      await iSee(tester, 'The search failed');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'The Glass Bargain');
    }, tags: ['MC-stories_search-03']);
    mcTestWidgets(
      '''Scrolling to the end of the first page loads the second once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'th');
        await iScrollTheResultsUntilTheNextPageLoads(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/stories?titleStartsWith=th&orderBy=title&offset=20&limit=20',
        );
      },
      tags: ['MC-stories_search-04'],
    );
    mcTestWidgets(
      '''A sort chip searches the same query again from the first page''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'th');
        await iTapTheSortChip(tester, 'Title Z–A');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/stories?titleStartsWith=th&orderBy=-title&offset=0&limit=20',
        );
        await theSortIsChosen(tester, 'Title Z–A');
      },
      tags: ['MC-stories_search-05'],
    );
    mcTestWidgets(
      '''The recent searches keep what was found, and the facets wait for a query''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iSearchForEachOf(tester, 'th');
        await theAppFinishesWritingToStorage(tester);
        await iOpenTheSearchAgain(tester);
        await theRecentSearchesAre(tester, 'th');
        await theFacetsAreNotShown(tester);
      },
      tags: ['MC-stories_search-06'],
    );
    mcTestWidgets('''A double tap on a result hands it over once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'th');
      await iTapTheResultTwiceInQuickSuccession(tester, 'The Glass Debt');
      await theAppWasAskedToOpenStory(tester, 'The Glass Debt');
    }, tags: ['MC-stories_search-07']);
    mcTestWidgets(
      '''A one-letter query sends nothing and shows the recent searches''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 't');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/stories');
        await theFacetsAreNotShown(tester);
      },
      tags: ['MC-stories_search-08'],
    );
  });
}
