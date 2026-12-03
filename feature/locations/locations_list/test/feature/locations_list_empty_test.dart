// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import './step/i_open_the_locations_list.dart';

void main() {
  group('''No locations''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'characters.locations_empty');
      await iOpenTheLocationsList(tester);
      await iSee(tester, 'No locations yet');
    }, tags: ['MC-locations_list-07']);
  });
}
