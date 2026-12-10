// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_articles_list.dart';

void main() {
  group('''No articles''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'editorial.articles_empty');
      await iOpenTheArticlesList(tester);
      await iSee(tester, 'No articles yet');
    }, tags: ['MC-news_feed-07']);
  });
}
