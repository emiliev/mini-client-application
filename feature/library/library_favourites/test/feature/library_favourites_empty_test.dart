// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_favourites_list.dart';

void main() {
  group('''No favourites''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'library.favourites_empty');
      await iOpenTheFavouritesList(tester);
      await iSee(tester, 'No favourites yet');
    }, tags: ['MC-library_favourites-07']);
  });
}
