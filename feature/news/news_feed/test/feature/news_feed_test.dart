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

import './step/i_dont_see_the_article_preview.dart';
import './step/i_open_the_articles_list.dart';
import './step/i_scroll_the_articles_list_until_i_see.dart';
import './step/i_scroll_the_articles_list_until_the_next_page_loads.dart';
import './step/i_see_the_article_preview_for.dart';
import './step/i_see_the_first_articles_in_headline_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_article.dart';
import './step/the_articles_list_keeps_its_scroll_position.dart';
import './step/the_articles_list_shows_articles.dart';

void main() {
  group('''Browse articles''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'editorial.articles');
    }

    mcTestWidgets('''The first page lists 20 articles in headline order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheArticlesList(tester);
      await iSee(tester, 'News');
      await theBackendReceived(tester, 'GET /v1/articles?offset=0&limit=20');
      await iSeeTheFirstArticlesInHeadlineOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-news_feed-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheArticlesList(tester);
      await iScrollTheArticlesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/articles?offset=20&limit=20',
      );
      await theArticlesListShowsArticles(tester, 40);
    }, tags: ['MC-news_feed-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheArticlesList(tester);
      await iTap(tester, 'Behind the Brass Wardens');
      await iSeeTheArticlePreviewFor(tester, 'Behind the Brass Wardens');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenArticle(tester, 'Behind the Brass Wardens');
    }, tags: ['MC-news_feed-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheArticlesList(tester);
        await iScrollTheArticlesListUntilISee(
          tester,
          'Notes on the Gilded Spire',
        );
        await iTap(tester, 'Notes on the Gilded Spire');
        await iSwipeBack(tester);
        await iDontSeeTheArticlePreview(tester);
        await theArticlesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-news_feed-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/articles', 'server_error');
      await iOpenTheArticlesList(tester);
      await iSee(tester, 'Articles could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Behind the Ashen Accord');
    }, tags: ['MC-news_feed-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheArticlesList(tester);
        await iTap(tester, 'Behind the Brass Wardens');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-news_feed-06'],
    );
    mcTestWidgets(
      '''Tapping a article previews that article ('Behind the Cobalt Quarter', 'Behind the Cobalt Quarter')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheArticlesList(tester);
        await iTap(tester, 'Behind the Cobalt Quarter');
        await iSeeTheArticlePreviewFor(tester, 'Behind the Cobalt Quarter');
      },
      tags: ['MC-news_feed-08'],
    );
    mcTestWidgets(
      '''Tapping a article previews that article ('Behind the Frost Signal', 'Behind the Frost Signal')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheArticlesList(tester);
        await iTap(tester, 'Behind the Frost Signal');
        await iSeeTheArticlePreviewFor(tester, 'Behind the Frost Signal');
      },
      tags: ['MC-news_feed-08'],
    );
  });
}
