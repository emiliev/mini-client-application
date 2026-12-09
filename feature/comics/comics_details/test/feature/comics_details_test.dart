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
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_dont_see_the_cover_page.dart';
import './step/i_open_comic.dart';
import './step/i_scroll_the_comic_to_the_end.dart';
import './step/i_scroll_the_comic_until_i_see.dart';
import './step/i_see_the_cover_page_of_comic.dart';
import './step/i_see_the_header_of_comic_with_its_bundled_cover.dart';
import './step/i_see_the_synopsis_of_comic.dart';
import './step/i_tap_the_cast_member.dart';
import './step/i_tap_the_cast_member_and_again_after_milliseconds.dart';
import './step/i_tap_the_cast_member_and_then_after_milliseconds.dart';
import './step/i_tap_the_cast_member_twice_in_quick_succession.dart';
import './step/i_tap_the_cover.dart';
import './step/i_tap_the_creator.dart';
import './step/i_tap_the_creator_twice_in_quick_succession.dart';
import './step/the_app_was_asked_to_open_character.dart';
import './step/the_app_was_asked_to_open_character_times.dart';
import './step/the_app_was_asked_to_open_characters_and.dart';
import './step/the_app_was_asked_to_open_creator_of_comic.dart';
import './step/the_characters_section_lists_the_cast_of_comic.dart';
import './step/the_creators_section_lists_the_credits_of_comic.dart';
import './step/the_fact_reads.dart';

void main() {
  group('''A comic's page''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.default');
    }

    mcTestWidgets('''The comic shows its cover, title, issue and synopsis''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenComic(tester, 501500);
      await theBackendReceived(tester, 'GET /v1/comics/501500');
      await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
      await iSee(tester, 'Issue #1');
      await iSee(tester, 'Synopsis');
      await iSeeTheSynopsisOfComic(tester, 501500);
    }, tags: ['T-0041-AC1', 'smoke']);
    mcTestWidgets('''The facts are formatted for English''', (tester) async {
      await bddSetUp(tester);
      await iOpenComic(tester, 501500);
      await iSee(tester, 'Details');
      await theFactReads(tester, 'Issue', '#1');
      await theFactReads(tester, 'Price', '\$3.99');
      await theFactReads(tester, 'Pages', '32');
      await theFactReads(tester, 'Released', 'Jan 10, 1988');
    }, tags: ['T-0041-AC1']);
    mcTestWidgets(
      '''The creators and characters sections list the comic's credits''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await theCreatorsSectionListsTheCreditsOfComic(tester, 501500);
        await iSee(tester, 'Esme Garrow');
        await iSee(tester, 'Cover artist');
        await theCharactersSectionListsTheCastOfComic(tester, 501500);
        await iSee(tester, 'Amber Vanguard');
        await iSee(tester, 'Prism Engineer');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/comics/501500');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'GET /v1/characters/:id',
        );
      },
      tags: ['T-0041-AC1'],
    );
    mcTestWidgets(
      '''A failed comic explains the problem and retries ('server_error', 'The server had a problem. Please try again later.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/comics/501500',
          'server_error',
        );
        await iOpenComic(tester, 501500);
        await iSee(tester, 'The comic could not be loaded');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
        await iDontSee(tester, 'The comic could not be loaded');
      },
      tags: ['T-0041-AC2'],
    );
    mcTestWidgets(
      '''A failed comic explains the problem and retries ('timeout', 'The request took too long. Please try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/comics/501500', 'timeout');
        await iOpenComic(tester, 501500);
        await iSee(tester, 'The comic could not be loaded');
        await iSee(tester, 'The request took too long. Please try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
        await iDontSee(tester, 'The comic could not be loaded');
      },
      tags: ['T-0041-AC2'],
    );
    mcTestWidgets(
      '''A failed comic explains the problem and retries ('offline', 'No connection. Check your network and try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/comics/501500', 'offline');
        await iOpenComic(tester, 501500);
        await iSee(tester, 'The comic could not be loaded');
        await iSee(tester, 'No connection. Check your network and try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
        await iDontSee(tester, 'The comic could not be loaded');
      },
      tags: ['T-0041-AC2'],
    );
    mcTestWidgets(
      '''A failed comic explains the problem and retries ('malformed', 'Something went wrong.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/comics/501500', 'malformed');
        await iOpenComic(tester, 501500);
        await iSee(tester, 'The comic could not be loaded');
        await iSee(tester, 'Something went wrong.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
        await iDontSee(tester, 'The comic could not be loaded');
      },
      tags: ['T-0041-AC2'],
    );
    mcTestWidgets('''A double Retry sends one request''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/comics/501500', 'malformed');
      await iOpenComic(tester, 501500);
      await iSee(tester, 'The comic could not be loaded');
      await theBackendRecovers(tester);
      await iTapTwiceInQuickSuccession(tester, 'Retry');
      await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/comics/501500');
    }, tags: ['T-0041-AC2']);
    mcTestWidgets('''An unknown comic shows that it was not found''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenComic(tester, 999999);
      await iSee(tester, 'Comic not found');
      await iSee(
        tester,
        'This comic does not exist or is no longer available.',
      );
      await iDontSee(tester, 'Retry');
      await nothingOverflows(tester);
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/comics/999999');
    }, tags: ['T-0041-AC2']);
    mcTestWidgets(
      '''Tapping a character hands it over to the app exactly once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCastMember(tester, 'Amber Vanguard');
        await theAppWasAskedToOpenCharacter(tester, 'Amber Vanguard');
      },
      tags: ['T-0041-AC3'],
    );
    mcTestWidgets(
      '''Tapping a creator hands them over to the app exactly once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCreator(tester, 'Esme Garrow');
        await theAppWasAskedToOpenCreatorOfComic(tester, 'Esme Garrow', 501500);
      },
      tags: ['T-0041-AC3'],
    );
    mcTestWidgets(
      '''A double tap on a character hands it over once (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCastMemberTwiceInQuickSuccession(tester, 'Amber Vanguard');
        await theAppWasAskedToOpenCharacter(tester, 'Amber Vanguard');
      },
      tags: ['T-0050-AC3'],
    );
    mcTestWidgets(
      '''A second tap 499 ms after the first is still the same tap (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCastMemberAndAgainAfterMilliseconds(
          tester,
          'Amber Vanguard',
          499,
        );
        await theAppWasAskedToOpenCharacter(tester, 'Amber Vanguard');
      },
      tags: ['T-0050-AC3'],
    );
    mcTestWidgets(
      '''A tap 501 ms after the first opens the character again (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCastMemberAndAgainAfterMilliseconds(
          tester,
          'Amber Vanguard',
          501,
        );
        await theAppWasAskedToOpenCharacterTimes(tester, 'Amber Vanguard', 2);
      },
      tags: ['T-0050-AC3'],
    );
    mcTestWidgets(
      '''Tapping a different character 450 ms later is not a double tap (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCastMemberAndThenAfterMilliseconds(
          tester,
          'Amber Vanguard',
          'Prism Engineer',
          450,
        );
        await theAppWasAskedToOpenCharactersAnd(
          tester,
          'Amber Vanguard',
          'Prism Engineer',
        );
      },
      tags: ['T-0050-AC3'],
    );
    mcTestWidgets(
      '''A double tap on a creator hands them over once (P-089)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenComic(tester, 501500);
        await iTapTheCreatorTwiceInQuickSuccession(tester, 'Esme Garrow');
        await theAppWasAskedToOpenCreatorOfComic(tester, 'Esme Garrow', 501500);
      },
      tags: ['T-0050-AC3'],
    );
    mcTestWidgets('''Tapping the cover opens it full size inside the flow''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenComic(tester, 501500);
      await iTapTheCover(tester);
      await iSeeTheCoverPageOfComic(tester, 501500);
      await iSwipeBack(tester);
      await iDontSeeTheCoverPage(tester);
      await iSeeTheHeaderOfComicWithItsBundledCover(tester, 501500);
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/comics/501500');
    });
    mcTestWidgets('''In German the sections and the formats are German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenComic(tester, 501500);
      await iSee(tester, 'Ausgabe #1');
      await iSee(tester, 'Zu Favoriten hinzufügen');
      await iSee(tester, 'Inhalt');
      await iSee(tester, 'Angaben');
      await theFactReads(tester, 'Ausgabe', '#1');
      await theFactReads(tester, 'Preis', '3,99 \$');
      await theFactReads(tester, 'Seiten', '32');
      await theFactReads(tester, 'Erschienen', '10. Jan. 1988');
      await iScrollTheComicUntilISee(tester, 'Mitwirkende');
      await iSee(tester, 'Autor');
      await iSee(tester, 'Coverzeichner');
      await iScrollTheComicUntilISee(tester, 'Figuren');
      await iSee(tester, 'Amber Vanguard');
    }, tags: ['T-0041-AC4', 'l10n']);
    mcTestWidgets('''In German a failed comic explains itself in German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await theBackendFailsWith(
        tester,
        'GET /v1/comics/501500',
        'server_error',
      );
      await iOpenComic(tester, 501500);
      await iSee(tester, 'Das Comic konnte nicht geladen werden');
      await iSee(tester, 'Erneut versuchen');
    }, tags: ['T-0041-AC4', 'l10n']);
    mcTestWidgets('''In German an unknown comic says so in German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenComic(tester, 999999);
      await iSee(tester, 'Comic nicht gefunden');
      await iSee(tester, 'Dieses Comic gibt es nicht oder nicht mehr.');
    }, tags: ['T-0041-AC4', 'l10n']);
    mcTestWidgets(
      '''The pseudo-locale renders every section without overflow''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await iOpenComic(tester, 501500);
        await iSee(tester, '[Íššúé #1 ~~~~]');
        await iSee(tester, '[Àðð ţó ƒàvóúŕíţéš ~~~~~~~]');
        await nothingOverflows(tester);
        await iScrollTheComicToTheEnd(tester);
        await iSee(tester, '[Çĥàŕàçţéŕš ~~~~]');
        await iSee(tester, '[Çóvéŕ àŕţíšţ ~~~~]');
        await nothingOverflows(tester);
        await iTapTheCover(tester);
        await iSeeTheCoverPageOfComic(tester, 501500);
        await nothingOverflows(tester);
      },
      tags: ['T-0041-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders the not-found page without overflow''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await iOpenComic(tester, 999999);
        await iSee(tester, '[Çóɱíç ñóţ ƀóúñð ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0041-AC4', 'l10n'],
    );
  });
}
