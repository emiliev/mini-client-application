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
import './step/i_open_the_filter_flow.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_field_shows.dart';
import './step/the_flow_completed_with.dart';
import './step/the_flow_has_not_completed.dart';
import './step/the_session_ends_elsewhere.dart';

void main() {
  group('''Create a filter in 3 steps''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'comics.comic_filters');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
    }

    mcTestWidgets('''The first step opens with an empty filter name''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheFilterFlow(tester);
      await iAmOnStep(tester, 1);
      await iSee(tester, 'Filter comics');
      await theFieldShows(tester, 'Filter name', '');
    }, tags: ['MC-comics_filter_picker-01', 'smoke']);
    mcTestWidgets('''An empty filter name blocks the first step''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheFilterFlow(tester);
      await iTap(tester, 'Next');
      await theErrorShowsUnderTheField(
        tester,
        'Enter a filter name.',
        'Filter name',
      );
      await iAmOnStep(tester, 1);
    }, tags: ['MC-comics_filter_picker-02']);
    mcTestWidgets('''Back keeps what was entered''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheFilterFlow(tester);
      await iEnterInTheField(tester, 'Silver age team-ups', 'Filter name');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 2);
      await iTap(tester, 'Back');
      await iAmOnStep(tester, 1);
      await theFieldShows(tester, 'Filter name', 'Silver age team-ups');
    }, tags: ['MC-comics_filter_picker-03']);
    mcTestWidgets('''Finishing sends one request and ends with the new id''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheFilterFlow(tester);
      await iEnterInTheField(tester, 'Silver age team-ups', 'Filter name');
      await iTap(tester, 'Next');
      await iEnterInTheField(tester, 'one-shots', 'Format');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 3);
      await iSee(tester, 'Filter name: Silver age team-ups');
      await iTap(tester, 'Send filter');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'POST /v1/me/comic-filters',
      );
      await theFlowCompletedWith(tester, 'cf-1');
    }, tags: ['MC-comics_filter_picker-04']);
    mcTestWidgets('''A double tap on the last step sends one request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheFilterFlow(tester);
      await iEnterInTheField(tester, 'Silver age team-ups', 'Filter name');
      await iTap(tester, 'Next');
      await iEnterInTheField(tester, 'one-shots', 'Format');
      await iTap(tester, 'Next');
      await iTapTwiceInQuickSuccession(tester, 'Send filter');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'POST /v1/me/comic-filters',
      );
      await theFlowCompletedWith(tester, 'cf-1');
    }, tags: ['MC-comics_filter_picker-05']);
    mcTestWidgets(
      '''A filter name the backend refuses takes the wizard back to the first step''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheFilterFlow(tester);
        await iEnterInTheField(tester, 'Modern age annuals', 'Filter name');
        await iTap(tester, 'Next');
        await iEnterInTheField(tester, 'one-shots', 'Format');
        await iTap(tester, 'Next');
        await iTap(tester, 'Send filter');
        await theBackendAnsweredWith(tester, 'POST /v1/me/comic-filters', 400);
        await iAmOnStep(tester, 1);
        await theErrorShowsUnderTheField(
          tester,
          'This filter name was not accepted.',
          'Filter name',
        );
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-comics_filter_picker-06'],
    );
    mcTestWidgets(
      '''A too long filter name is refused before a request is spent on it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheFilterFlow(tester);
        await iEnterInTheField(
          tester,
          'ddddddddddddddddddddddddddddddddddddddddddddddddd',
          'Filter name',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Use at most 40 characters.',
          'Filter name',
        );
      },
      tags: ['MC-comics_filter_picker-07'],
    );
    mcTestWidgets(
      '''A session that ends while the save runs hands out no result''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheFilterFlow(tester);
        await iEnterInTheField(tester, 'Silver age team-ups', 'Filter name');
        await iTap(tester, 'Next');
        await iEnterInTheField(tester, 'one-shots', 'Format');
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/comic-filters');
        await iTap(tester, 'Send filter');
        await theAppSends(tester, 'POST /v1/me/comic-filters');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'POST /v1/me/comic-filters');
        await iSee(tester, 'You are no longer signed in as before');
        await theFlowHasNotCompleted(tester);
      },
      tags: ['MC-comics_filter_picker-08'],
    );
  });
}
