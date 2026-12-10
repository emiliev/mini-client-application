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
import 'package:mc_test_utils/session.dart';

import './step/i_dont_see_the_character_preview.dart';
import './step/i_open_the_characters_list.dart';
import './step/i_scroll_the_characters_list_to_the_end.dart';
import './step/i_scroll_the_characters_list_until_i_see.dart';
import './step/i_see_the_character_preview_for.dart';
import './step/i_see_the_first_characters_in_name_order_with_their_bundled_art.dart';
import './step/i_tap_and_in_quick_succession.dart';
import './step/the_app_was_asked_to_open_character.dart';
import './step/the_characters_list_keeps_its_scroll_position.dart';
import './step/the_characters_list_shows_characters.dart';

void main() {
  group('''Browse characters''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
      await theBackendServes(tester, 'comics.default');
    }

    mcTestWidgets('''The first page lists 30 characters in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCharactersList(tester);
      await iSee(tester, 'Characters');
      await theBackendReceived(tester, 'GET /v1/characters?offset=0&limit=30');
      await iSeeTheFirstCharactersInNameOrderWithTheirBundledArt(tester, 30);
    }, tags: ['T-0032-AC1', 'smoke']);
    mcTestWidgets(
      '''A failed first page explains the problem and retries ('server_error', 'The server had a problem. Please try again later.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'server_error');
        await iOpenTheCharactersList(tester);
        await iSee(tester, 'Characters could not be loaded');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSee(tester, 'Amber Alchemist');
        await iDontSee(tester, 'Characters could not be loaded');
      },
      tags: ['T-0032-AC2'],
    );
    mcTestWidgets(
      '''A failed first page explains the problem and retries ('timeout', 'The request took too long. Please try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'timeout');
        await iOpenTheCharactersList(tester);
        await iSee(tester, 'Characters could not be loaded');
        await iSee(tester, 'The request took too long. Please try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSee(tester, 'Amber Alchemist');
        await iDontSee(tester, 'Characters could not be loaded');
      },
      tags: ['T-0032-AC2'],
    );
    mcTestWidgets(
      '''A failed first page explains the problem and retries ('offline', 'No connection. Check your network and try again.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'offline');
        await iOpenTheCharactersList(tester);
        await iSee(tester, 'Characters could not be loaded');
        await iSee(tester, 'No connection. Check your network and try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSee(tester, 'Amber Alchemist');
        await iDontSee(tester, 'Characters could not be loaded');
      },
      tags: ['T-0032-AC2'],
    );
    mcTestWidgets(
      '''A failed first page explains the problem and retries ('malformed', 'Something went wrong.')''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/characters', 'malformed');
        await iOpenTheCharactersList(tester);
        await iSee(tester, 'Characters could not be loaded');
        await iSee(tester, 'Something went wrong.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSee(tester, 'Amber Alchemist');
        await iDontSee(tester, 'Characters could not be loaded');
      },
      tags: ['T-0032-AC2'],
    );
    mcTestWidgets(
      '''A failed second page keeps the loaded characters and offers Retry''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'GET /v1/characters?offset=30',
          'server_error',
        );
        await iOpenTheCharactersList(tester);
        await iScrollTheCharactersListToTheEnd(tester);
        await iSee(tester, 'Could not load more characters.');
        await iSee(tester, 'Retry');
        await theCharactersListShowsCharacters(tester, 30);
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theCharactersListShowsCharacters(tester, 60);
        await iDontSee(tester, 'Could not load more characters.');
      },
      tags: ['T-0032-AC2'],
    );
    mcTestWidgets('''Tapping a character opens its preview inside the flow''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCharactersList(tester);
      await iTap(tester, 'Amber Alchemist');
      await iSeeTheCharacterPreviewFor(tester, 'Amber Alchemist');
      await iSee(tester, 'See full profile');
    }, tags: ['T-0032-AC3']);
    mcTestWidgets('''The full profile hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCharactersList(tester);
      await iTap(tester, 'Amber Alchemist');
      await iTap(tester, 'See full profile');
      await theAppWasAskedToOpenCharacter(tester, 'Amber Alchemist');
    }, tags: ['T-0032-AC3']);
    mcTestWidgets(
      '''A second tap while the preview slides in keeps the first character''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCharactersList(tester);
        await iTapAndInQuickSuccession(tester, 'Amber Alchemist', 'Amber Bard');
        await iSeeTheCharacterPreviewFor(tester, 'Amber Alchemist');
        await iTap(tester, 'See full profile');
        await theAppWasAskedToOpenCharacter(tester, 'Amber Alchemist');
      },
      tags: ['T-0032-AC3'],
    );
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCharactersList(tester);
        await iScrollTheCharactersListUntilISee(tester, 'Amber Herald');
        await iTap(tester, 'Amber Herald');
        await iSeeTheCharacterPreviewFor(tester, 'Amber Herald');
        await iSwipeBack(tester);
        await iDontSeeTheCharacterPreview(tester);
        await theCharactersListKeepsItsScrollPosition(tester);
        await iSee(tester, 'Amber Herald');
        await theCharactersListShowsCharacters(tester, 30);
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/characters');
      },
      tags: ['T-0032-AC3'],
    );
    mcTestWidgets(
      '''In German the title and the preview button come from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheCharactersList(tester);
        await iSee(tester, 'Figuren');
        await iTap(tester, 'Amber Alchemist');
        await iSee(tester, 'Vollständiges Profil ansehen');
      },
      tags: ['T-0032-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders the list and the preview without overflow''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await iOpenTheCharactersList(tester);
        await iSee(tester, '[Çĥàŕàçţéŕš ~~~~]');
        await nothingOverflows(tester);
        await iTap(tester, 'Amber Alchemist');
        await iSee(tester, '[Šéé fúļļ þŕófíļé ~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0032-AC4', 'l10n'],
    );
  });
}
