// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/errors_were_reported.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/assertions/the_field_reads.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/milliseconds_pass.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_the_icon_button.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_filter_by.dart';
import './step/i_open_the_search.dart';
import './step/i_open_the_search_for.dart';
import './step/i_open_the_search_for_without_waiting.dart';
import './step/i_scroll_the_results_to_the_end.dart';
import './step/i_tap_the_action_of_the_comics_section.dart';
import './step/i_tap_the_result.dart';
import './step/i_tap_the_result_and_again_after_milliseconds.dart';
import './step/i_tap_the_result_twice_in_quick_succession.dart';
import './step/the_app_was_asked_to_open_character.dart';
import './step/the_app_was_asked_to_open_character_times.dart';
import './step/the_app_was_asked_to_open_comic.dart';
import './step/the_characters_section_offers.dart';
import './step/the_characters_section_shows_the_first_characters_for_with_their_art.dart';
import './step/the_chip_is_not_selected.dart';
import './step/the_chip_is_selected.dart';
import './step/the_comics_section_offers.dart';
import './step/the_comics_section_shows_the_first_comics_for_with_their_art.dart';
import './step/the_field_does_not_have_the_keyboard_focus.dart';
import './step/the_field_has_the_keyboard_focus.dart';
import './step/the_results_show_only_the_characters_section.dart';
import './step/the_results_show_only_the_comics_section.dart';
import './step/the_results_show_the_characters_section_then_the_comics_section.dart';

void main() {
  group('''Search characters and comics''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'discovery.default');
    }

    mcTestWidgets(
      '''Typing a name shows its characters, then its comics, in the backend's ranking''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
        await theBackendReceived(tester, 'GET /v1/search?q=spi&limit=20');
        await theResultsShowTheCharactersSectionThenTheComicsSection(tester);
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          5,
          'spi',
        );
        await theComicsSectionShowsTheFirstComicsForWithTheirArt(
          tester,
          5,
          'spi',
        );
        await iSee(tester, 'Characters (152)');
        await iSee(tester, 'Comics (400)');
        await theCharactersSectionOffers(tester, 'Show 20');
        await theComicsSectionOffers(tester, 'Show 20');
      },
      tags: ['T-0046-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''A type chip shows one type's whole first page and sends no request''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iFilterBy(tester, 'Comics');
        await theResultsShowOnlyTheComicsSection(tester);
        await theComicsSectionShowsTheFirstComicsForWithTheirArt(
          tester,
          20,
          'spi',
        );
        await iScrollTheResultsToTheEnd(tester);
        await iSee(tester, 'Showing 20 of 400');
        await iFilterBy(tester, 'Characters');
        await theResultsShowOnlyTheCharactersSection(tester);
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          20,
          'spi',
        );
        await iScrollTheResultsToTheEnd(tester);
        await iSee(tester, 'Showing 20 of 152');
        await iFilterBy(tester, 'All');
        await theResultsShowTheCharactersSectionThenTheComicsSection(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
      },
      tags: ['T-0046-AC1', 'T-0046-AC6'],
    );
    mcTestWidgets('''Show more on a section picks its chip''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iTapTheActionOfTheComicsSection(tester);
      await theResultsShowOnlyTheComicsSection(tester);
      await theChipIsSelected(tester, 'Comics');
      await theChipIsNotSelected(tester, 'All');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
    }, tags: ['T-0046-AC1']);
    mcTestWidgets('''The chosen chip stays for the next query''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iFilterBy(tester, 'Characters');
      await iType(tester, 'amber');
      await theResultsShowOnlyTheCharactersSection(tester);
      await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
        tester,
        20,
        'amber',
      );
    }, tags: ['T-0046-AC1']);
    mcTestWidgets(
      '''A name only one type has shows the other section as empty''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'Spire Warden');
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          1,
          'Spire Warden',
        );
        await iSee(tester, 'No comics match “Spire Warden”.');
        await iSee(tester, 'Characters (1)');
        await iSee(tester, 'Comics (0)');
        await iDontSee(tester, 'Show 1');
        await nothingOverflows(tester);
      },
      tags: ['T-0046-AC1'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('server_error', 'The server had a problem. Please try again later.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/search', 'server_error');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await errorsWereReported(tester, 1);
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          5,
          'spi',
        );
        await iDontSee(tester, 'The search failed');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('timeout', 'The request took too long. Please try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/search', 'timeout');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'The request took too long. Please try again.');
        await errorsWereReported(tester, 1);
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          5,
          'spi',
        );
        await iDontSee(tester, 'The search failed');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('offline', 'No connection. Check your network and try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/search', 'offline');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'No connection. Check your network and try again.');
        await errorsWereReported(tester, 1);
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          5,
          'spi',
        );
        await iDontSee(tester, 'The search failed');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets(
      '''A failed search explains the problem, and Retry searches the same query again ('malformed', 'Something went wrong.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/search', 'malformed');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'Something went wrong.');
        await errorsWereReported(tester, 1);
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
          tester,
          5,
          'spi',
        );
        await iDontSee(tester, 'The search failed');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets('''A double Retry sends one request''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/search', 'malformed');
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iSee(tester, 'The search failed');
      await theBackendRecovers(tester);
      await iTapTwiceInQuickSuccession(tester, 'Retry');
      await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
        tester,
        5,
        'spi',
      );
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/search?q=spi');
    }, tags: ['T-0046-AC2']);
    mcTestWidgets('''A name nothing matches shows that nothing was found''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'zzzz');
      await iSee(tester, 'No results');
      await iSee(
        tester,
        'Nothing matches “zzzz”. Check the spelling or try another name.',
      );
      await iDontSee(tester, 'Retry');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search?q=zzzz');
    }, tags: ['T-0046-AC2']);
    mcTestWidgets('''A query under 2 characters sends no request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 's');
      await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/search');
      await iSee(tester, 'Search for characters and comics by name.');
      await iType(tester, ' s ');
      await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/search');
      await iType(tester, 'sp');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
      await theBackendReceived(tester, 'GET /v1/search?q=sp');
    }, tags: ['T-0046-AC2']);
    mcTestWidgets(
      '''Shortening the query under 2 characters hides the results''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'Spindle Alchemist');
        await iType(tester, 's');
        await iDontSee(tester, 'Spindle Alchemist');
        await iSee(tester, 'Search for characters and comics by name.');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets(
      '''Tapping a character hands it over to the app exactly once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iTapTheResult(tester, 'Spindle Alchemist');
        await theAppWasAskedToOpenCharacter(tester, 'Spindle Alchemist');
      },
      tags: ['T-0046-AC3'],
    );
    mcTestWidgets('''Tapping a comic hands it over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iTapTheResult(tester, 'Spindle Chronicles #1');
      await theAppWasAskedToOpenComic(tester, 'Spindle Chronicles #1');
    }, tags: ['T-0046-AC3']);
    mcTestWidgets('''A search opened with a query searches it at once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearchForWithoutWaiting(tester, 'spi');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search?q=spi');
      await theFieldReads(tester, 'spi');
      await theFieldDoesNotHaveTheKeyboardFocus(tester);
      await millisecondsPass(tester, 0);
      await theCharactersSectionShowsTheFirstCharactersForWithTheirArt(
        tester,
        5,
        'spi',
      );
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search?q=spi');
    }, tags: ['T-0046-AC5', 'T-0046-AC6']);
    mcTestWidgets(
      '''A search opened with a blank query opens on the recent searches, ready to type''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearchFor(tester, '  ');
        await iSee(tester, 'Search for characters and comics by name.');
        await theFieldHasTheKeyboardFocus(tester);
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/search');
      },
      tags: ['T-0046-AC5'],
    );
    mcTestWidgets(
      '''A query the backend counts as too short shows the recent searches, not a failure ('é', 0)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'é');
        await iSee(tester, 'Search for characters and comics by name.');
        await iDontSee(tester, 'The search failed');
        await iDontSee(tester, 'Retry');
        await noErrorWasReported(tester);
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/search');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets(
      '''A query the backend counts as too short shows the recent searches, not a failure ('e\\u0301', 1)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'e\u0301');
        await iSee(tester, 'Search for characters and comics by name.');
        await iDontSee(tester, 'The search failed');
        await iDontSee(tester, 'Retry');
        await noErrorWasReported(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets(
      '''A query the backend counts as too short shows the recent searches, not a failure ('\\u0301\\u0301', 1)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, '\u0301\u0301');
        await iSee(tester, 'Search for characters and comics by name.');
        await iDontSee(tester, 'The search failed');
        await iDontSee(tester, 'Retry');
        await noErrorWasReported(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search');
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets('''A double tap on a result hands it over once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iTapTheResultTwiceInQuickSuccession(tester, 'Spindle Alchemist');
      await theAppWasAskedToOpenCharacter(tester, 'Spindle Alchemist');
    }, tags: ['T-0046-AC3']);
    mcTestWidgets(
      '''A second tap 499 ms after the first is still the same tap''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iTapTheResultAndAgainAfterMilliseconds(
          tester,
          'Spindle Alchemist',
          499,
        );
        await theAppWasAskedToOpenCharacter(tester, 'Spindle Alchemist');
      },
      tags: ['T-0046-AC3'],
    );
    mcTestWidgets('''A tap 501 ms after the first opens the result again''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iTapTheResultAndAgainAfterMilliseconds(
        tester,
        'Spindle Alchemist',
        501,
      );
      await theAppWasAskedToOpenCharacterTimes(tester, 'Spindle Alchemist', 2);
    }, tags: ['T-0046-AC3']);
    mcTestWidgets(
      '''In German the field, the chips and the sections are German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSearch(tester);
        await iSee(tester, 'Suche');
        await iSee(tester, 'Figuren und Comics suchen');
        await iSee(tester, 'Suche Figuren und Comics nach ihrem Namen.');
        await iType(tester, 'spi');
        await iSee(tester, 'Alle');
        await iSee(tester, 'Figuren');
        await iSee(tester, 'Comics');
        await iSee(tester, 'Figuren (152)');
        await iSee(tester, 'Comics (400)');
        await theCharactersSectionOffers(tester, '20 zeigen');
        await iFilterBy(tester, 'Figuren');
        await iScrollTheResultsToTheEnd(tester);
        await iSee(tester, '20 von 152 angezeigt');
        await iType(tester, 'Spire Warden');
        await iFilterBy(tester, 'Alle');
        await iSee(tester, 'Keine Comics passen zu „Spire Warden“.');
      },
      tags: ['T-0046-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German nothing found and a failure explain themselves in German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSearch(tester);
        await iType(tester, 'zzzz');
        await iSee(tester, 'Keine Treffer');
        await iSee(
          tester,
          'Nichts passt zu „zzzz“. Prüfe die Schreibweise oder versuche einen anderen Namen.',
        );
        await theBackendFailsWith(tester, 'GET /v1/search', 'server_error');
        await iType(tester, 'spi');
        await iSee(tester, 'Die Suche ist fehlgeschlagen');
        await iSee(tester, 'Erneut versuchen');
      },
      tags: ['T-0046-AC4', 'l10n'],
    );
    mcTestWidgets('''In German the recent searches are German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await theAppFinishesWritingToStorage(tester);
      await iTapTheIconButton(tester, 'Suche löschen');
      await iSee(tester, 'Letzte Suchen');
      await iSee(tester, 'Löschen');
    }, tags: ['T-0046-AC4', 'l10n']);
    mcTestWidgets(
      '''The pseudo-locale renders every state without overflow''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await iOpenTheSearch(tester);
        await iSee(
          tester,
          '[Šéàŕçĥ ƀóŕ çĥàŕàçţéŕš àñð çóɱíçš ƀý ñàɱé. ~~~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
        await iType(tester, 'spi');
        await iSee(tester, '[Çĥàŕàçţéŕš (152) ~~~~~]');
        await theCharactersSectionOffers(tester, '[Šĥóŵ 20 ~~]');
        await nothingOverflows(tester);
        await iFilterBy(tester, '[Çóɱíçš ~~]');
        await iScrollTheResultsToTheEnd(tester);
        await iSee(tester, '[Šĥóŵíñĝ 20 óƀ 400 ~~~~~]');
        await nothingOverflows(tester);
        await iType(tester, 'Spire Warden');
        await iFilterBy(tester, '[Àļļ ~]');
        await iSee(tester, '[Ñó çóɱíçš ɱàţçĥ “Spire Warden”. ~~~~~~~~]');
        await nothingOverflows(tester);
        await iType(tester, 'zzzz');
        await iSee(tester, '[Ñó ŕéšúļţš ~~~~]');
        await nothingOverflows(tester);
        await theAppFinishesWritingToStorage(tester);
        await iTapTheIconButton(tester, '[Çļéàŕ šéàŕçĥ ~~~~~]');
        await iSee(tester, '[Ŕéçéñţ šéàŕçĥéš ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0046-AC4', 'l10n'],
    );
    mcTestWidgets('''The pseudo-locale renders a failure without overflow''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await thePseudolocaleIsActive(tester);
      await theBackendFailsWith(tester, 'GET /v1/search', 'server_error');
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iSee(tester, '[Ţĥé šéàŕçĥ ƀàíļéð ~~~~~~~]');
      await nothingOverflows(tester);
    }, tags: ['T-0046-AC4', 'l10n']);
  });
}
