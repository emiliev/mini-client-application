// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/the_field_reads.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/milliseconds_pass.dart';
import 'package:mc_test_steps/environment/the_app_can_no_longer_write_to_storage.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/interaction/i_press_search_on_the_keyboard.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_the_icon_button.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_steps/interaction/i_type_one_character_at_a_time.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_search.dart';
import './step/i_open_the_search_again.dart';
import './step/i_search_for_each_of.dart';
import './step/i_tap_the_recent_search.dart';
import './step/i_tap_the_sort_chip.dart';
import './step/the_recent_searches_are.dart';
import './step/the_results_show_the_first_characters_for.dart';

void main() {
  group('''Search as you type''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets(
      '''Typing one character at a time sends one request, for the whole word''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iTypeOneCharacterAtATime(tester, 'spi');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/characters');
        await millisecondsPass(tester, 299);
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/characters');
        await millisecondsPass(tester, 1);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi',
        );
        await millisecondsPass(tester, 500);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
      },
      tags: ['T-0071-AC2', 'smoke'],
    );
    mcTestWidgets('''The keyboard's Search key searches at once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iTypeOneCharacterAtATime(tester, 'spi');
      await iPressSearchOnTheKeyboard(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters?nameStartsWith=spi',
      );
      await millisecondsPass(tester, 300);
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
      await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
    }, tags: ['T-0071-AC2']);
    mcTestWidgets(
      '''A pause inside the word sends a request for each pause''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iTypeOneCharacterAtATime(tester, 'sp');
        await millisecondsPass(tester, 300);
        await iTypeOneCharacterAtATime(tester, 'spi');
        await millisecondsPass(tester, 300);
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=sp',
        );
        await theBackendReceived(
          tester,
          'GET /v1/characters?nameStartsWith=spi',
        );
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''A slow answer for an older query does not replace the newer one's''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await theBackendHolds(
          tester,
          'GET /v1/characters?nameStartsWith=spire',
        );
        await iType(tester, 'spire');
        await theAppSends(tester, 'GET /v1/characters?nameStartsWith=spire');
        await iType(tester, 'spin');
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spin');
        await theBackendReleases(
          tester,
          'GET /v1/characters?nameStartsWith=spire',
        );
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spin');
        await iDontSee(tester, 'Spire Alchemist');
        await theFieldReads(tester, 'spin');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/characters?offset=0',
        );
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''Answers that arrive in reverse order end on the newer query's''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await theBackendHolds(
          tester,
          'GET /v1/characters?nameStartsWith=spire',
        );
        await theBackendHolds(tester, 'GET /v1/characters?nameStartsWith=spin');
        await iType(tester, 'spire');
        await theAppSends(tester, 'GET /v1/characters?nameStartsWith=spire');
        await iType(tester, 'spin');
        await theAppSends(tester, 'GET /v1/characters?nameStartsWith=spin');
        await theBackendReleases(
          tester,
          'GET /v1/characters?nameStartsWith=spin',
        );
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spin');
        await theBackendReleases(
          tester,
          'GET /v1/characters?nameStartsWith=spire',
        );
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spin');
        await iDontSee(tester, 'Spire Alchemist');
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''Clearing the field while a request is in flight shows the recent searches''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await theAppFinishesWritingToStorage(tester);
        await theBackendHolds(tester, 'GET /v1/characters?nameStartsWith=spi');
        await iType(tester, 'spi');
        await theAppSends(tester, 'GET /v1/characters?nameStartsWith=spi');
        await iTapTheIconButton(tester, 'Clear search');
        await theRecentSearchesAre(tester, 'amber');
        await theBackendReleases(
          tester,
          'GET /v1/characters?nameStartsWith=spi',
        );
        await theAppFinishesWritingToStorage(tester);
        await theRecentSearchesAre(tester, 'amber');
        await iDontSee(tester, 'Spindle Alchemist');
        await theFieldReads(tester, '');
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''Changing the query while a request is in flight drops the old answer, and the old query is not saved''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await theBackendHolds(tester, 'GET /v1/characters?nameStartsWith=spi');
        await iType(tester, 'spi');
        await theAppSends(tester, 'GET /v1/characters?nameStartsWith=spi');
        await iTapTheIconButton(tester, 'Clear search');
        await theBackendReleases(
          tester,
          'GET /v1/characters?nameStartsWith=spi',
        );
        await theAppFinishesWritingToStorage(tester);
        await iDontSee(tester, 'Spindle Alchemist');
        await iSee(tester, 'Search for characters by the start of their name.');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''The searches that found something are remembered, most recent first, without repeats, at most 10''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iSearchForEachOf(
          tester,
          'spi, amber, brass, zzzz, cinder, dusk, ember, frost, gale, hollow, iron, jade, kestrel, spi',
        );
        await theAppFinishesWritingToStorage(tester);
        await iTapTheIconButton(tester, 'Clear search');
        await theRecentSearchesAre(
          tester,
          'spi, kestrel, jade, iron, hollow, gale, frost, ember, dusk, cinder',
        );
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets('''The recent searches survive a new search flow''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iSearchForEachOf(tester, 'amber, spi');
      await theAppFinishesWritingToStorage(tester);
      await iOpenTheSearchAgain(tester);
      await theRecentSearchesAre(tester, 'spi, amber');
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
    }, tags: ['T-0071-AC2']);
    mcTestWidgets('''Tapping a recent search searches it at once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iSearchForEachOf(tester, 'amber, spi');
      await theAppFinishesWritingToStorage(tester);
      await iOpenTheSearchAgain(tester);
      await iTapTheRecentSearch(tester, 'amber');
      await theBackendReceivedRequestsFor(
        tester,
        2,
        'GET /v1/characters?nameStartsWith=amber',
      );
      await theFieldReads(tester, 'amber');
      await millisecondsPass(tester, 0);
      await theResultsShowTheFirstCharactersFor(tester, 30, 'amber');
      await millisecondsPass(tester, 300);
      await theBackendReceivedRequestsFor(
        tester,
        2,
        'GET /v1/characters?nameStartsWith=amber&offset=0',
      );
    }, tags: ['T-0071-AC2']);
    mcTestWidgets('''A facet change does not save the query again''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'amber');
      await theAppFinishesWritingToStorage(tester);
      await iTapTheSortChip(tester, 'Name Z–A');
      await theAppFinishesWritingToStorage(tester);
      await iTapTheIconButton(tester, 'Clear search');
      await theRecentSearchesAre(tester, 'amber');
    }, tags: ['T-0071-AC2']);
    mcTestWidgets(
      '''Clear forgets the recent searches, also for the next search flow''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iSearchForEachOf(tester, 'amber, spi');
        await theAppFinishesWritingToStorage(tester);
        await iOpenTheSearchAgain(tester);
        await iTap(tester, 'Clear');
        await iSee(tester, 'Search for characters by the start of their name.');
        await theAppFinishesWritingToStorage(tester);
        await iOpenTheSearchAgain(tester);
        await iSee(tester, 'Search for characters by the start of their name.');
        await iDontSee(tester, 'Recent searches');
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''A search that cannot be saved still shows its results and keeps the recent searches''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await theAppFinishesWritingToStorage(tester);
        await theAppCanNoLongerWriteToStorage(tester);
        await iType(tester, 'spi');
        await theAppFinishesWritingToStorage(tester);
        await theResultsShowTheFirstCharactersFor(tester, 30, 'spi');
        await iTapTheIconButton(tester, 'Clear search');
        await theRecentSearchesAre(tester, 'amber');
      },
      tags: ['T-0071-AC2'],
    );
    mcTestWidgets(
      '''A Clear that fails keeps the recent searches and says so''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iSearchForEachOf(tester, 'amber, spi');
        await theAppFinishesWritingToStorage(tester);
        await iOpenTheSearchAgain(tester);
        await theAppCanNoLongerWriteToStorage(tester);
        await iTap(tester, 'Clear');
        await theAppFinishesWritingToStorage(tester);
        await theRecentSearchesAre(tester, 'spi, amber');
        await iSee(
          tester,
          'Your recent searches could not be cleared. Please try again.',
        );
        await iOpenTheSearchAgain(tester);
        await theRecentSearchesAre(tester, 'spi, amber');
        await iDontSee(
          tester,
          'Your recent searches could not be cleared. Please try again.',
        );
      },
      tags: ['T-0071-AC2'],
    );
  });
}
