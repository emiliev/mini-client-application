// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_story.dart';
import './step/signing_in_is_cancelled.dart';
import './step/story_is_a_favourite_of.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_favourite_toggle_shows_enabled_and_on.dart';

void main() {
  group('''A story's page''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.stories');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''The page loads the story''', (tester) async {
      await bddSetUp(tester);
      await iOpenStory(tester, 430027);
      await theBackendReceived(tester, 'GET /v1/stories/430027');
      await iSee(tester, 'Midnight Echo');
      await iSee(tester, 'Add to favourites');
    }, tags: ['MC-stories_details-01', 'smoke']);
    mcTestWidgets('''An unknown story says so''', (tester) async {
      await bddSetUp(tester);
      await iOpenStory(tester, 431838);
      await iSee(tester, 'Story not found');
    }, tags: ['MC-stories_details-02']);
    mcTestWidgets('''A failed load offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/stories/430027',
        'server_error',
      );
      await iOpenStory(tester, 430027);
      await iSee(tester, 'The story could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Midnight Echo');
    }, tags: ['MC-stories_details-03']);
    mcTestWidgets('''A signed-in reader favourites the story''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenStory(tester, 430027);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theFavouriteToggleShowsEnabledAndOn(
        tester,
        'Remove from favourites',
      );
      await storyIsAFavouriteOf(tester, 430027, 'reader@mini-client.test');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
    }, tags: ['MC-stories_details-04']);
    mcTestWidgets(
      '''Backing out of sign-in changes nothing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenStory(tester, 430027);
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
      tags: ['MC-stories_details-05'],
    );
    mcTestWidgets('''In German the toggle comes from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenStory(tester, 430027);
      await iSee(tester, 'Zu Favoriten hinzufügen');
    }, tags: ['MC-stories_details-06']);
  });
}
