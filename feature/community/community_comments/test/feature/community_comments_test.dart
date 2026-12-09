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

import './step/i_dont_see_the_comment_preview.dart';
import './step/i_open_the_comments_list.dart';
import './step/i_scroll_the_comments_list_until_i_see.dart';
import './step/i_scroll_the_comments_list_until_the_next_page_loads.dart';
import './step/i_see_the_comment_preview_for.dart';
import './step/i_see_the_first_comments_in_line_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_comment.dart';
import './step/the_comments_list_keeps_its_scroll_position.dart';
import './step/the_comments_list_shows_comments.dart';

void main() {
  group('''Browse comments''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'community.comments');
    }

    mcTestWidgets('''The first page lists 20 comments in line order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCommentsList(tester);
      await iSee(tester, 'Comments');
      await theBackendReceived(tester, 'GET /v1/comments?offset=0&limit=20');
      await iSeeTheFirstCommentsInLineOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-community_comments-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheCommentsList(tester);
      await iScrollTheCommentsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/comments?offset=20&limit=20',
      );
      await theCommentsListShowsComments(tester, 40);
    }, tags: ['MC-community_comments-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCommentsList(tester);
      await iTap(tester, 'Called that panel');
      await iSeeTheCommentPreviewFor(tester, 'Called that panel');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenComment(tester, 'Called that panel');
    }, tags: ['MC-community_comments-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCommentsList(tester);
        await iScrollTheCommentsListUntilISee(tester, 'Missed that panel');
        await iTap(tester, 'Missed that panel');
        await iSwipeBack(tester);
        await iDontSeeTheCommentPreview(tester);
        await theCommentsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-community_comments-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/comments', 'server_error');
      await iOpenTheCommentsList(tester);
      await iSee(tester, 'Comments could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Called that cameo');
    }, tags: ['MC-community_comments-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheCommentsList(tester);
        await iTap(tester, 'Called that panel');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-community_comments-06'],
    );
    mcTestWidgets(
      '''Tapping a comment previews that comment ('Called that panel', 'Called that panel')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCommentsList(tester);
        await iTap(tester, 'Called that panel');
        await iSeeTheCommentPreviewFor(tester, 'Called that panel');
      },
      tags: ['MC-community_comments-08'],
    );
    mcTestWidgets(
      '''Tapping a comment previews that comment ('Called that cameo', 'Called that cameo')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCommentsList(tester);
        await iTap(tester, 'Called that cameo');
        await iSeeTheCommentPreviewFor(tester, 'Called that cameo');
      },
      tags: ['MC-community_comments-08'],
    );
  });
}
