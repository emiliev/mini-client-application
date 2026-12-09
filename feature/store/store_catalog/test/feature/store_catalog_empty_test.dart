// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_products_list.dart';

void main() {
  group('''No products''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'commerce.products_empty');
      await iOpenTheProductsList(tester);
      await iSee(tester, 'No products yet');
    }, tags: ['MC-store_catalog-07']);
  });
}
