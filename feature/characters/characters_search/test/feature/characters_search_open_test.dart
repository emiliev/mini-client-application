// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_steps/interaction/i_tap_the_icon_button.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_search.dart';
import './step/i_scroll_the_results_to_the_end.dart';
import './step/i_tap_the_result.dart';
import './step/i_tap_the_result_and_again_after_milliseconds.dart';
import './step/i_tap_the_result_twice_in_quick_succession.dart';
import './step/i_tap_the_team_chip.dart';
import './step/the_app_was_asked_to_open_character.dart';
import './step/the_app_was_asked_to_open_character_times.dart';
import './step/the_results_show_the_first_characters_for.dart';

void main() {
  group('''Open a result and read the search in other languages''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets(
      '''Tapping a result hands the character over to the app exactly once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iTapTheResult(tester, 'Spindle Alchemist');
        await theAppWasAskedToOpenCharacter(tester, 'Spindle Alchemist');
      },
      tags: ['T-0071-AC4'],
    );
    mcTestWidgets('''A double tap on a result hands it over once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iTapTheResultTwiceInQuickSuccession(tester, 'Spindle Alchemist');
      await theAppWasAskedToOpenCharacter(tester, 'Spindle Alchemist');
    }, tags: ['T-0071-AC4']);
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
      tags: ['T-0071-AC4'],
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
    }, tags: ['T-0071-AC4']);
    mcTestWidgets(
      '''A result deep in the list, after a page was loaded, opens that character''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSearch(tester);
        await iType(tester, 'amber');
        await iScrollTheResultsToTheEnd(tester);
        await iTapTheResult(tester, 'Amber Wanderer');
        await theAppWasAskedToOpenCharacter(tester, 'Amber Wanderer');
      },
      tags: ['T-0071-AC4'],
    );
    mcTestWidgets(
      '''In German the field, the facets and the states are German at 1 and 2 times the text size (1)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 1);
        await iOpenTheSearch(tester);
        await iSee(tester, 'Suche');
        await iSee(tester, 'Figuren nach Namen suchen');
        await iSee(tester, 'Suche Figuren nach dem Anfang ihres Namens.');
        await nothingOverflows(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'Name A–Z');
        await iSee(tester, 'Zuletzt aktualisiert');
        await theResultsShowTheFirstCharactersFor(tester, 5, 'spi');
        await nothingOverflows(tester);
        await iTapTheTeamChip(tester, 'The Undertow');
        await iType(tester, 'zzzz');
        await iSee(tester, 'Keine Figuren gefunden');
        await iSee(
          tester,
          'Keine Figur von The Undertow hat einen Namen, der mit „zzzz“ beginnt. Versuche ein anderes Team oder einen anderen Namen.',
        );
        await nothingOverflows(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'server_error');
        await iType(tester, 'spi');
        await iSee(tester, 'Die Suche ist fehlgeschlagen');
        await iSee(tester, 'Erneut versuchen');
        await nothingOverflows(tester);
      },
      tags: ['T-0071-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German the field, the facets and the states are German at 1 and 2 times the text size (2)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 2);
        await iOpenTheSearch(tester);
        await iSee(tester, 'Suche');
        await iSee(tester, 'Figuren nach Namen suchen');
        await iSee(tester, 'Suche Figuren nach dem Anfang ihres Namens.');
        await nothingOverflows(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'Name A–Z');
        await iSee(tester, 'Zuletzt aktualisiert');
        await theResultsShowTheFirstCharactersFor(tester, 5, 'spi');
        await nothingOverflows(tester);
        await iTapTheTeamChip(tester, 'The Undertow');
        await iType(tester, 'zzzz');
        await iSee(tester, 'Keine Figuren gefunden');
        await iSee(
          tester,
          'Keine Figur von The Undertow hat einen Namen, der mit „zzzz“ beginnt. Versuche ein anderes Team oder einen anderen Namen.',
        );
        await nothingOverflows(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'server_error');
        await iType(tester, 'spi');
        await iSee(tester, 'Die Suche ist fehlgeschlagen');
        await iSee(tester, 'Erneut versuchen');
        await nothingOverflows(tester);
      },
      tags: ['T-0071-AC4', 'l10n'],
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
      await nothingOverflows(tester);
    }, tags: ['T-0071-AC4', 'l10n']);
    mcTestWidgets(
      '''The pseudo-locale renders every state without overflow at 1 and 2 times the text size (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iOpenTheSearch(tester);
        await iSee(tester, '[Šéàŕçĥ çĥàŕàçţéŕš ƀý ñàɱé ~~~~~~~~~~]');
        await iSee(
          tester,
          '[Šéàŕçĥ ƒóŕ çĥàŕàçţéŕš ƀý ţĥé šţàŕţ óƒ ţĥéíŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
        await iType(tester, 'spi');
        await iSee(tester, '[Ñàɱé À–Ž ~~~]');
        await theResultsShowTheFirstCharactersFor(tester, 5, 'spi');
        await nothingOverflows(tester);
        await iTapTheTeamChip(tester, 'Open Road');
        await iType(tester, 'zzzz');
        await iSee(tester, '[Ñó çĥàŕàçţéŕš ƒóúñð ~~~~~~~~]');
        await nothingOverflows(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'server_error');
        await iType(tester, 'spi');
        await iSee(tester, '[Ţĥé šéàŕçĥ ƒàíļéð ~~~~~~~]');
        await nothingOverflows(tester);
        await theAppFinishesWritingToStorage(tester);
        await iTapTheIconButton(tester, '[Çļéàŕ šéàŕçĥ ~~~~~]');
        await iSee(tester, '[Ŕéçéñţ šéàŕçĥéš ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0071-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders every state without overflow at 1 and 2 times the text size (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenTheSearch(tester);
        await iSee(tester, '[Šéàŕçĥ çĥàŕàçţéŕš ƀý ñàɱé ~~~~~~~~~~]');
        await iSee(
          tester,
          '[Šéàŕçĥ ƒóŕ çĥàŕàçţéŕš ƀý ţĥé šţàŕţ óƒ ţĥéíŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
        await iType(tester, 'spi');
        await iSee(tester, '[Ñàɱé À–Ž ~~~]');
        await theResultsShowTheFirstCharactersFor(tester, 5, 'spi');
        await nothingOverflows(tester);
        await iTapTheTeamChip(tester, 'Open Road');
        await iType(tester, 'zzzz');
        await iSee(tester, '[Ñó çĥàŕàçţéŕš ƒóúñð ~~~~~~~~]');
        await nothingOverflows(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'server_error');
        await iType(tester, 'spi');
        await iSee(tester, '[Ţĥé šéàŕçĥ ƒàíļéð ~~~~~~~]');
        await nothingOverflows(tester);
        await theAppFinishesWritingToStorage(tester);
        await iTapTheIconButton(tester, '[Çļéàŕ šéàŕçĥ ~~~~~]');
        await iSee(tester, '[Ŕéçéñţ šéàŕçĥéš ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0071-AC4', 'l10n'],
    );
  });
}
