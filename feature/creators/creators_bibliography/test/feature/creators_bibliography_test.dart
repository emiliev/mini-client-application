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

import './step/i_dont_see_the_issue_preview.dart';
import './step/i_open_the_issues_list.dart';
import './step/i_scroll_the_issues_list_until_i_see.dart';
import './step/i_scroll_the_issues_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_issues_in_title_order_with_their_bundled_art.dart';
import './step/i_see_the_issue_preview_for.dart';
import './step/the_app_was_asked_to_open_issue.dart';
import './step/the_issues_list_keeps_its_scroll_position.dart';
import './step/the_issues_list_shows_issues.dart';

void main() {
  group('''Browse issues''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.issues');
    }

    mcTestWidgets('''The first page lists 20 issues in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheIssuesList(tester);
      await iSee(tester, 'Bibliography');
      await theBackendReceived(tester, 'GET /v1/issues?offset=0&limit=20');
      await iSeeTheFirstIssuesInTitleOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-creators_bibliography-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheIssuesList(tester);
      await iScrollTheIssuesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/issues?offset=20&limit=20',
      );
      await theIssuesListShowsIssues(tester, 40);
    }, tags: ['MC-creators_bibliography-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheIssuesList(tester);
      await iTap(tester, 'Ashgrove #11');
      await iSeeTheIssuePreviewFor(tester, 'Ashgrove #11');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenIssue(tester, 'Ashgrove #11');
    }, tags: ['MC-creators_bibliography-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheIssuesList(tester);
        await iScrollTheIssuesListUntilISee(tester, 'Ashvale #9');
        await iTap(tester, 'Ashvale #9');
        await iSwipeBack(tester);
        await iDontSeeTheIssuePreview(tester);
        await theIssuesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-creators_bibliography-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/issues', 'server_error');
      await iOpenTheIssuesList(tester);
      await iSee(tester, 'Issues could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashgrove #1');
    }, tags: ['MC-creators_bibliography-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheIssuesList(tester);
        await iTap(tester, 'Ashgrove #11');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-creators_bibliography-06'],
    );
    mcTestWidgets(
      '''Tapping a issue previews that issue ('Ashgrove #12', 'Ashgrove #12')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheIssuesList(tester);
        await iTap(tester, 'Ashgrove #12');
        await iSeeTheIssuePreviewFor(tester, 'Ashgrove #12');
      },
      tags: ['MC-creators_bibliography-08'],
    );
    mcTestWidgets(
      '''Tapping a issue previews that issue ('Ashgrove #10', 'Ashgrove #10')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheIssuesList(tester);
        await iTap(tester, 'Ashgrove #10');
        await iSeeTheIssuePreviewFor(tester, 'Ashgrove #10');
      },
      tags: ['MC-creators_bibliography-08'],
    );
  });
}
