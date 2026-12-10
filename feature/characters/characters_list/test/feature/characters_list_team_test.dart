// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_characters_list_for_team.dart';
import './step/the_characters_list_shows_the_first_characters_of_team.dart';

void main() {
  group('''The characters list for one team''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets(
      '''A list opened with a team shows only that team's characters''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCharactersListForTeam(tester, 'harbor-watch');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/characters?team=harbor-watch&offset=0&limit=30',
        );
        await theCharactersListShowsTheFirstCharactersOfTeam(
          tester,
          30,
          'Harbor Watch',
        );
      },
      tags: ['T-0071-AC3'],
    );
    mcTestWidgets(
      '''A list opened with an id no team has is empty, not the whole cast''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCharactersListForTeam(tester, 'red');
        await iSee(tester, 'No characters yet');
      },
      tags: ['T-0071-AC3'],
    );
  });
}
