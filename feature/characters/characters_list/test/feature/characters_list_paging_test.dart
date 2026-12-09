// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/interaction/i_pull_to_refresh.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_characters_list.dart';
import './step/i_scroll_the_characters_list_to_the_end.dart';
import './step/i_scroll_the_characters_list_until_the_next_page_loads.dart';
import './step/the_characters_list_shows_characters.dart';

void main() {
  group('''Characters list paging''', () {
    mcTestWidgets(
      '''Scrolling to the end of the first page loads the second once''',
      (tester) async {
        await theBackendServes(tester, 'characters.default');
        await iOpenTheCharactersList(tester);
        await iScrollTheCharactersListUntilTheNextPageLoads(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?offset=30&limit=30',
        );
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
        await theCharactersListShowsCharacters(tester, 60);
      },
      tags: ['T-0032-AC5'],
    );
    mcTestWidgets('''At the last page no further page is requested''', (
      tester,
    ) async {
      await theBackendServes(tester, 'characters.paged_45');
      await iOpenTheCharactersList(tester);
      await iScrollTheCharactersListToTheEnd(tester);
      await iSee(tester, 'Hero 45');
      await theCharactersListShowsCharacters(tester, 45);
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
      await iScrollTheCharactersListToTheEnd(tester);
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/characters');
    }, tags: ['T-0032-AC5']);
    mcTestWidgets('''An empty catalogue says so''', (tester) async {
      await theBackendServes(tester, 'characters.empty');
      await iOpenTheCharactersList(tester);
      await iSee(tester, 'No characters yet');
      await iSee(tester, 'New characters will show up here.');
    });
    mcTestWidgets('''Pulling down reloads the first page''', (tester) async {
      await theBackendServes(tester, 'characters.paged_45');
      await iOpenTheCharactersList(tester);
      await iPullToRefresh(tester);
      await theBackendReceivedRequestsFor(
        tester,
        2,
        'GET /v1/characters?offset=0',
      );
      await theCharactersListShowsCharacters(tester, 30);
    });
  });
}
