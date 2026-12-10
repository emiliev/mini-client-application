// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_dont_see_the_story_preview.dart';
import './step/i_open_the_stories_list.dart';
import './step/i_scroll_the_stories_list_until_i_see.dart';
import './step/i_scroll_the_stories_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_stories_in_title_order_with_their_bundled_art.dart';
import './step/i_see_the_story_preview_for.dart';
import './step/the_app_was_asked_to_open_story.dart';
import './step/the_stories_list_keeps_its_scroll_position.dart';
import './step/the_stories_list_shows_stories.dart';

void main() {
  group('''Browse stories''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.stories');
    }

    mcTestWidgets('''The first page lists 20 stories in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheStoriesList(tester);
      await iSee(tester, 'Stories');
      await theBackendReceived(tester, 'GET /v1/stories?offset=0&limit=20');
      await iSeeTheFirstStoriesInTitleOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-stories_list-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheStoriesList(tester);
      await iScrollTheStoriesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/stories?offset=20&limit=20',
      );
      await theStoriesListShowsStories(tester, 40);
    }, tags: ['MC-stories_list-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheStoriesList(tester);
      await iTap(tester, 'Hollow Echo');
      await iSeeTheStoryPreviewFor(tester, 'Hollow Echo');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenStory(tester, 'Hollow Echo');
    }, tags: ['MC-stories_list-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStoriesList(tester);
        await iScrollTheStoriesListUntilISee(tester, 'Midnight Crossing');
        await iTap(tester, 'Midnight Crossing');
        await iSwipeBack(tester);
        await iDontSeeTheStoryPreview(tester);
        await theStoriesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-stories_list-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/stories', 'server_error');
      await iOpenTheStoriesList(tester);
      await iSee(tester, 'Stories could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Hollow Bargain');
    }, tags: ['MC-stories_list-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheStoriesList(tester);
        await iTap(tester, 'Hollow Echo');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-stories_list-06'],
    );
    mcTestWidgets(
      '''Tapping a story previews that story ('Hollow Debt', 'Hollow Debt')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStoriesList(tester);
        await iTap(tester, 'Hollow Debt');
        await iSeeTheStoryPreviewFor(tester, 'Hollow Debt');
      },
      tags: ['MC-stories_list-08'],
    );
    mcTestWidgets(
      '''Tapping a story previews that story ('Hollow Bargain', 'Hollow Bargain')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheStoriesList(tester);
        await iTap(tester, 'Hollow Bargain');
        await iSeeTheStoryPreviewFor(tester, 'Hollow Bargain');
      },
      tags: ['MC-stories_list-08'],
    );
  });
}
