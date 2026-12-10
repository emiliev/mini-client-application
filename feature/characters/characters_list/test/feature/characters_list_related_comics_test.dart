// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_characters_list.dart';
import './step/i_scroll_the_preview_until_i_see.dart';
import './step/i_see_the_character_preview_for.dart';
import './step/i_see_the_related_comics_of.dart';
import './step/the_app_was_asked_to_open_comic.dart';

void main() {
  group('''A character's comics''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets('''The preview lists the comics the character appears in''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendServes(tester, 'comics.default');
      await iOpenTheCharactersList(tester);
      await iTap(tester, 'Amber Alchemist');
      await iSee(tester, 'Comics');
      await iSeeTheRelatedComicsOf(tester, 'Amber Alchemist');
      await theBackendReceived(
        tester,
        'GET /v1/comics?characterId=100486&limit=5',
      );
    }, tags: ['T-0041-AC5']);
    mcTestWidgets('''A related comic hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendServes(tester, 'comics.default');
      await iOpenTheCharactersList(tester);
      await iTap(tester, 'Amber Alchemist');
      await iScrollThePreviewUntilISee(tester, 'Amber Requiem #8');
      await iTap(tester, 'Amber Requiem #8');
      await theAppWasAskedToOpenComic(tester, 'Amber Requiem #8');
    }, tags: ['T-0041-AC5']);
    mcTestWidgets(
      '''Related comics that fail to load offer Retry, and the preview stays''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendServes(tester, 'comics.default');
        await theBackendFailsWith(tester, 'GET /v1/comics', 'server_error');
        await iOpenTheCharactersList(tester);
        await iTap(tester, 'Amber Alchemist');
        await iSeeTheCharacterPreviewFor(tester, 'Amber Alchemist');
        await iSee(tester, 'Comics could not be loaded.');
        await theBackendRecovers(tester);
        await iScrollThePreviewUntilISee(tester, 'Retry');
        await iTap(tester, 'Retry');
        await iSeeTheRelatedComicsOf(tester, 'Amber Alchemist');
      },
    );
    mcTestWidgets(
      '''A double Retry of the related comics sends one request''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendServes(tester, 'comics.default');
        await theBackendFailsWith(tester, 'GET /v1/comics', 'malformed');
        await iOpenTheCharactersList(tester);
        await iTap(tester, 'Amber Alchemist');
        await iSee(tester, 'Comics could not be loaded.');
        await theBackendRecovers(tester);
        await iScrollThePreviewUntilISee(tester, 'Retry');
        await iTapTwiceInQuickSuccession(tester, 'Retry');
        await iSeeTheRelatedComicsOf(tester, 'Amber Alchemist');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/comics');
      },
      tags: ['T-0041-AC5'],
    );
    mcTestWidgets('''A character in no comic says so''', (tester) async {
      await bddSetUp(tester);
      await theBackendServes(tester, 'comics.empty');
      await iOpenTheCharactersList(tester);
      await iTap(tester, 'Amber Alchemist');
      await iSee(tester, 'No comics yet.');
    });
  });
}
