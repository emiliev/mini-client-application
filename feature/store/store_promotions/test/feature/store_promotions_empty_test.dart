// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_promotions_list.dart';

void main() {
  group('''No promotions''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'commerce.promotions_empty');
      await iOpenThePromotionsList(tester);
      await iSee(tester, 'No promotions yet');
    }, tags: ['MC-store_promotions-07']);
  });
}
