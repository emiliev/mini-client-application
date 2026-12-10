// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_character.dart';
import './step/i_scroll_the_profile_to_the_end.dart';
import './step/i_scroll_the_profile_until_i_see.dart';
import './step/i_see_the_bio_of_character.dart';
import './step/i_see_the_header_of_character_with_its_bundled_portrait.dart';
import './step/i_tap_the_comic.dart';
import './step/i_tap_the_comic_and_again_after_milliseconds.dart';
import './step/i_tap_the_comic_and_then_after_milliseconds.dart';
import './step/i_tap_the_comic_twice_in_quick_succession.dart';
import './step/the_app_was_asked_to_open_comic.dart';
import './step/the_app_was_asked_to_open_comic_times.dart';
import './step/the_app_was_asked_to_open_comics_and.dart';
import './step/the_comics_row_lists_the_comics_of_character.dart';
import './step/the_fact_reads.dart';
import './step/the_stats_chart_reads_then.dart';
import './step/the_stats_chart_shows_the_stats_of_character.dart';
import './step/there_is_no_comics_row.dart';

void main() {
  group('''A character's profile''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
      await theBackendServes(tester, 'comics.default');
    }

    mcTestWidgets(
      '''The profile shows the header, the bio, the stats, the comics and the favourite''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await theBackendReceived(tester, 'GET /v1/characters/100002');
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
        await iSee(tester, 'Also known as The Sentinel');
        await iSee(tester, 'Add to favourites');
        await iSee(tester, 'Biography');
        await iSeeTheBioOfCharacter(tester, 100002);
        await iSee(tester, 'Power stats');
        await theStatsChartShowsTheStatsOfCharacter(tester, 100002);
        await iScrollTheProfileUntilISee(tester, 'Comics');
        await theComicsRowListsTheComicsOfCharacter(tester, 100002);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters/100002',
        );
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/comics');
      },
      tags: ['T-0067-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''The details name the origin, the team, the first appearance and the powers''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iScrollTheProfileUntilISee(tester, 'Details');
        await theFactReads(tester, 'Origin', 'a clockmaker\'s daughter');
        await theFactReads(tester, 'Team', 'The Undertow');
        await theFactReads(tester, 'First appeared', '1984');
        await theFactReads(
          tester,
          'Powers',
          'Frost breath, Memory reading, Tidal command',
        );
      },
      tags: ['T-0067-AC1'],
    );
    mcTestWidgets('''A character with no aliases shows no aliases line''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenCharacter(tester, 100000);
      await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100000);
      await iDontSee(tester, 'Also known as');
      await theStatsChartShowsTheStatsOfCharacter(tester, 100000);
    }, tags: ['T-0067-AC1']);
    mcTestWidgets(
      '''A character no comic features says so instead of showing a row''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 101187);
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 101187);
        await iScrollTheProfileUntilISee(tester, 'No comics yet.');
        await thereIsNoComicsRow(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/comics');
      },
      tags: ['T-0067-AC1'],
    );
    mcTestWidgets(
      '''A failed character explains the problem and retries ('server_error', 'The server had a problem. Please try again later.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'The character could not be loaded');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
        await iDontSee(tester, 'The character could not be loaded');
      },
      tags: ['T-0067-AC2'],
    );
    mcTestWidgets(
      '''A failed character explains the problem and retries ('timeout', 'The request took too long. Please try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'timeout',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'The character could not be loaded');
        await iSee(tester, 'The request took too long. Please try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
        await iDontSee(tester, 'The character could not be loaded');
      },
      tags: ['T-0067-AC2'],
    );
    mcTestWidgets(
      '''A failed character explains the problem and retries ('offline', 'No connection. Check your network and try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'offline',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'The character could not be loaded');
        await iSee(tester, 'No connection. Check your network and try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
        await iDontSee(tester, 'The character could not be loaded');
      },
      tags: ['T-0067-AC2'],
    );
    mcTestWidgets(
      '''A failed character explains the problem and retries ('malformed', 'Something went wrong.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'malformed',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'The character could not be loaded');
        await iSee(tester, 'Something went wrong.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
        await iDontSee(tester, 'The character could not be loaded');
      },
      tags: ['T-0067-AC2'],
    );
    mcTestWidgets(
      '''Failed comics fail the page, and Retry loads both again''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/comics', 'server_error');
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'The character could not be loaded');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/characters/100002',
        );
        await theBackendReceivedRequestsFor(tester, 4, 'GET /v1/comics');
      },
      tags: ['T-0067-AC2'],
    );
    mcTestWidgets('''A double Retry sends one request''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/characters/100002',
        'malformed',
      );
      await iOpenCharacter(tester, 100002);
      await iSee(tester, 'The character could not be loaded');
      await theBackendRecovers(tester);
      await iTapTwiceInQuickSuccession(tester, 'Retry');
      await iSeeTheHeaderOfCharacterWithItsBundledPortrait(tester, 100002);
      await theBackendReceivedRequestsFor(
        tester,
        2,
        'GET /v1/characters/100002',
      );
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/comics');
    }, tags: ['T-0067-AC2']);
    mcTestWidgets('''An unknown character shows that it was not found''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenCharacter(tester, 999999);
      await iSee(tester, 'Character not found');
      await iSee(
        tester,
        'This character does not exist or is no longer available.',
      );
      await iDontSee(tester, 'Retry');
      await nothingOverflows(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/characters/999999',
      );
    }, tags: ['T-0067-AC2']);
    mcTestWidgets(
      '''An unknown character is not found even when the comics fail''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/comics', 'server_error');
        await iOpenCharacter(tester, 999999);
        await iSee(tester, 'Character not found');
        await iDontSee(tester, 'The character could not be loaded');
      },
      tags: ['T-0067-AC2'],
    );
    mcTestWidgets('''Tapping a comic hands it over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenCharacter(tester, 100002);
      await iTapTheComic(tester, 'Brass Crossing #8');
      await theAppWasAskedToOpenComic(tester, 'Brass Crossing #8');
    }, tags: ['T-0067-AC3']);
    mcTestWidgets('''A double tap on a comic hands it over once (P-089)''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenCharacter(tester, 100002);
      await iTapTheComicTwiceInQuickSuccession(tester, 'Brass Crossing #8');
      await theAppWasAskedToOpenComic(tester, 'Brass Crossing #8');
    }, tags: ['T-0067-AC3']);
    mcTestWidgets(
      '''A second tap 499 ms after the first is still the same tap (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTapTheComicAndAgainAfterMilliseconds(
          tester,
          'Brass Crossing #8',
          499,
        );
        await theAppWasAskedToOpenComic(tester, 'Brass Crossing #8');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A tap 501 ms after the first opens the comic again (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTapTheComicAndAgainAfterMilliseconds(
          tester,
          'Brass Crossing #8',
          501,
        );
        await theAppWasAskedToOpenComicTimes(tester, 'Brass Crossing #8', 2);
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''Tapping a different comic 450 ms later is not a double tap (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTapTheComicAndThenAfterMilliseconds(
          tester,
          'Brass Crossing #8',
          'Cinder Reckoning #2',
          450,
        );
        await theAppWasAskedToOpenComicsAnd(
          tester,
          'Brass Crossing #8',
          'Cinder Reckoning #2',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets('''In German the sections and labels are German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenCharacter(tester, 100002);
      await iSee(tester, 'Auch bekannt als The Sentinel');
      await iSee(tester, 'Zu Favoriten hinzufügen');
      await iSee(tester, 'Biografie');
      await iSee(tester, 'Kraftwerte');
      await theStatsChartReadsThen(
        tester,
        'Kraftwerte von Spiral Warden',
        'Intelligenz: 72, Stärke: 93, Tempo: 10, Robustheit: 26, Energie: 93, Kampfkraft: 68',
      );
      await iScrollTheProfileUntilISee(tester, 'Angaben');
      await theFactReads(tester, 'Herkunft', 'a clockmaker\'s daughter');
      await theFactReads(tester, 'Erster Auftritt', '1984');
      await theFactReads(
        tester,
        'Kräfte',
        'Frost breath, Memory reading, Tidal command',
      );
    }, tags: ['T-0067-AC4', 'l10n']);
    mcTestWidgets(
      '''The stats chart reads each stat in English for a screen reader''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await theStatsChartReadsThen(
          tester,
          'Power stats of Spiral Warden',
          'Intelligence: 72, Strength: 93, Speed: 10, Durability: 26, Energy: 93, Combat: 68',
        );
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German a failed character explains itself in German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Die Figur konnte nicht geladen werden');
        await iSee(tester, 'Erneut versuchen');
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets('''In German an unknown character says so in German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenCharacter(tester, 999999);
      await iSee(tester, 'Figur nicht gefunden');
      await iSee(tester, 'Diese Figur gibt es nicht oder nicht mehr.');
    }, tags: ['T-0067-AC4', 'l10n']);
    mcTestWidgets(
      '''In German a character nobody features says so in German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenCharacter(tester, 101187);
        await iScrollTheProfileUntilISee(tester, 'Noch keine Comics.');
        await thereIsNoComicsRow(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x nothing overflows on any state (1)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 1);
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Biografie');
        await nothingOverflows(tester);
        await iScrollTheProfileToTheEnd(tester);
        await iSee(tester, 'Angaben');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x nothing overflows on any state (2)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 2);
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Biografie');
        await nothingOverflows(tester);
        await iScrollTheProfileToTheEnd(tester);
        await iSee(tester, 'Angaben');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x nothing overflows on any section (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iOpenCharacter(tester, 100002);
        await iSee(tester, '[Ɓíóĝŕàþĥý ~~~~]');
        await iSee(tester, '[Àļšó ķñóŵñ àš The Sentinel ~~~~~~]');
        await iSee(tester, '[Àðð ţó ƒàvóúŕíţéš ~~~~~~~]');
        await nothingOverflows(tester);
        await iScrollTheProfileUntilISee(tester, '[Þóŵéŕ šţàţš ~~~~]');
        await nothingOverflows(tester);
        await iScrollTheProfileUntilISee(tester, '[Çóɱíçš ~~]');
        await nothingOverflows(tester);
        await iScrollTheProfileToTheEnd(tester);
        await iSee(tester, '[Ðéţàíļš ~~~]');
        await theFactReads(tester, '[Óŕíĝíñ ~~]', 'a clockmaker\'s daughter');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x nothing overflows on any section (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenCharacter(tester, 100002);
        await iSee(tester, '[Ɓíóĝŕàþĥý ~~~~]');
        await iSee(tester, '[Àļšó ķñóŵñ àš The Sentinel ~~~~~~]');
        await iSee(tester, '[Àðð ţó ƒàvóúŕíţéš ~~~~~~~]');
        await nothingOverflows(tester);
        await iScrollTheProfileUntilISee(tester, '[Þóŵéŕ šţàţš ~~~~]');
        await nothingOverflows(tester);
        await iScrollTheProfileUntilISee(tester, '[Çóɱíçš ~~]');
        await nothingOverflows(tester);
        await iScrollTheProfileToTheEnd(tester);
        await iSee(tester, '[Ðéţàíļš ~~~]');
        await theFactReads(tester, '[Óŕíĝíñ ~~]', 'a clockmaker\'s daughter');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x a character nobody features does not overflow (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iOpenCharacter(tester, 101187);
        await iScrollTheProfileUntilISee(tester, '[Ñó çóɱíçš ýéţ. ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x a character nobody features does not overflow (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenCharacter(tester, 101187);
        await iScrollTheProfileUntilISee(tester, '[Ñó çóɱíçš ýéţ. ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x the not-found and the failed states do not overflow (1, 999999, 'Figur nicht gefunden')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 1);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 999999);
        await iSee(tester, 'Figur nicht gefunden');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x the not-found and the failed states do not overflow (2, 999999, 'Figur nicht gefunden')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 2);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 999999);
        await iSee(tester, 'Figur nicht gefunden');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x the not-found and the failed states do not overflow (1, 100002, 'Die Figur konnte nicht geladen werden')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 1);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Die Figur konnte nicht geladen werden');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x the not-found and the failed states do not overflow (2, 100002, 'Die Figur konnte nicht geladen werden')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 2);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Die Figur konnte nicht geladen werden');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x the not-found and the failed states do not overflow (1, 999999, '[Çĥàŕàçţéŕ ñóţ ƒóúñð ~~~~~~~~]')''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 999999);
        await iSee(tester, '[Çĥàŕàçţéŕ ñóţ ƒóúñð ~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x the not-found and the failed states do not overflow (2, 999999, '[Çĥàŕàçţéŕ ñóţ ƒóúñð ~~~~~~~~]')''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 999999);
        await iSee(tester, '[Çĥàŕàçţéŕ ñóţ ƒóúñð ~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x the not-found and the failed states do not overflow (1, 100002, '[Ţĥé çĥàŕàçţéŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]')''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, '[Ţĥé çĥàŕàçţéŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x the not-found and the failed states do not overflow (2, 100002, '[Ţĥé çĥàŕàçţéŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]')''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, '[Ţĥé çĥàŕàçţéŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
  });
}
