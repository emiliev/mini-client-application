// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_am_on_step.dart';
import './step/i_enter_in_the_field.dart';
import './step/i_open_the_team_flow.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_field_shows.dart';
import './step/the_flow_completed_with.dart';
import './step/the_flow_has_not_completed.dart';
import './step/the_session_ends_elsewhere.dart';

void main() {
  group('''Create a team in 3 steps''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'characters.teams');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
    }

    mcTestWidgets('''The first step opens with an empty team name''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTeamFlow(tester);
      await iAmOnStep(tester, 1);
      await iSee(tester, 'Build a team');
      await theFieldShows(tester, 'Team name', '');
    }, tags: ['MC-teams_builder-01', 'smoke']);
    mcTestWidgets('''An empty team name blocks the first step''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTeamFlow(tester);
      await iTap(tester, 'Next');
      await theErrorShowsUnderTheField(
        tester,
        'Enter a team name.',
        'Team name',
      );
      await iAmOnStep(tester, 1);
    }, tags: ['MC-teams_builder-02']);
    mcTestWidgets('''Back keeps what was entered''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheTeamFlow(tester);
      await iEnterInTheField(tester, 'Harbor Lights', 'Team name');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 2);
      await iTap(tester, 'Back');
      await iAmOnStep(tester, 1);
      await theFieldShows(tester, 'Team name', 'Harbor Lights');
    }, tags: ['MC-teams_builder-03']);
    mcTestWidgets('''Finishing sends one request and ends with the new id''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTeamFlow(tester);
      await iEnterInTheField(tester, 'Harbor Lights', 'Team name');
      await iTap(tester, 'Next');
      await iEnterInTheField(tester, 'We keep the night watch.', 'Motto');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 3);
      await iSee(tester, 'Team name: Harbor Lights');
      await iTap(tester, 'Send team');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/teams');
      await theFlowCompletedWith(tester, 'tm-1');
    }, tags: ['MC-teams_builder-04']);
    mcTestWidgets('''A double tap on the last step sends one request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTeamFlow(tester);
      await iEnterInTheField(tester, 'Harbor Lights', 'Team name');
      await iTap(tester, 'Next');
      await iEnterInTheField(tester, 'We keep the night watch.', 'Motto');
      await iTap(tester, 'Next');
      await iTapTwiceInQuickSuccession(tester, 'Send team');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/teams');
      await theFlowCompletedWith(tester, 'tm-1');
    }, tags: ['MC-teams_builder-05']);
    mcTestWidgets(
      '''A team name the backend refuses takes the wizard back to the first step''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTeamFlow(tester);
        await iEnterInTheField(tester, 'Harbor League', 'Team name');
        await iTap(tester, 'Next');
        await iEnterInTheField(tester, 'We keep the night watch.', 'Motto');
        await iTap(tester, 'Next');
        await iTap(tester, 'Send team');
        await theBackendAnsweredWith(tester, 'POST /v1/me/teams', 400);
        await iAmOnStep(tester, 1);
        await theErrorShowsUnderTheField(
          tester,
          'This team name was not accepted.',
          'Team name',
        );
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-teams_builder-06'],
    );
    mcTestWidgets(
      '''A too long team name is refused before a request is spent on it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTeamFlow(tester);
        await iEnterInTheField(
          tester,
          'ddddddddddddddddddddddddddddddddddddddddddddddddd',
          'Team name',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Use at most 40 characters.',
          'Team name',
        );
      },
      tags: ['MC-teams_builder-07'],
    );
    mcTestWidgets(
      '''A session that ends while the save runs hands out no result''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTeamFlow(tester);
        await iEnterInTheField(tester, 'Harbor Lights', 'Team name');
        await iTap(tester, 'Next');
        await iEnterInTheField(tester, 'We keep the night watch.', 'Motto');
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/teams');
        await iTap(tester, 'Send team');
        await theAppSends(tester, 'POST /v1/me/teams');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'POST /v1/me/teams');
        await iSee(tester, 'You are no longer signed in as before');
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-teams_builder-08'],
    );
  });
}
