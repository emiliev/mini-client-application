// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import './step/i_open_issue.dart';
import './step/issue_is_a_favourite_of.dart';
import './step/signing_in_is_cancelled.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_favourite_toggle_shows_enabled_and_on.dart';

void main() {
  group('''A issue's page''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.issues');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''The page loads the issue''', (tester) async {
      await bddSetUp(tester);
      await iOpenIssue(tester, 390037);
      await theBackendReceived(tester, 'GET /v1/issues/390037');
      await iSee(tester, 'Brindle #10');
      await iSee(tester, 'Add to favourites');
    }, tags: ['MC-comics_credits-01', 'smoke']);
    mcTestWidgets('''An unknown issue says so''', (tester) async {
      await bddSetUp(tester);
      await iOpenIssue(tester, 399898);
      await iSee(tester, 'Issue not found');
    }, tags: ['MC-comics_credits-02']);
    mcTestWidgets('''A failed load offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/issues/390037',
        'server_error',
      );
      await iOpenIssue(tester, 390037);
      await iSee(tester, 'The issue could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Brindle #10');
    }, tags: ['MC-comics_credits-03']);
    mcTestWidgets('''A signed-in reader favourites the issue''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenIssue(tester, 390037);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theFavouriteToggleShowsEnabledAndOn(
        tester,
        'Remove from favourites',
      );
      await issueIsAFavouriteOf(tester, 390037, 'collector@mini-client.test');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
    }, tags: ['MC-comics_credits-04']);
    mcTestWidgets(
      '''Backing out of sign-in changes nothing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenIssue(tester, 390037);
        await iTap(tester, 'Add to favourites');
        await signingInIsCancelled(tester);
        await iSee(tester, 'Add to favourites');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          '* /v1/me/favourites/:kind/:id',
        );
      },
      tags: ['MC-comics_credits-05'],
    );
    mcTestWidgets('''In German the toggle comes from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenIssue(tester, 390037);
      await iSee(tester, 'Zu Favoriten hinzufügen');
    }, tags: ['MC-comics_credits-06']);
  });
}
