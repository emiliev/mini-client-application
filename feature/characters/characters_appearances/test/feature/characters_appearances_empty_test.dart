// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_appearances_list.dart';

void main() {
  group('''No appearances''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'characters.appearances_empty');
      await iOpenTheAppearancesList(tester);
      await iSee(tester, 'No appearances yet');
    }, tags: ['MC-characters_appearances-07']);
  });
}
