// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/no_analytics_event_was_tracked.dart';
import 'package:mc_test_steps/analytics/the_screen_was_tracked.dart';
import 'package:mc_test_steps/analytics/the_screens_tracked_are.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_app.dart';

void main() {
  group('''Screen tracking in the app''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets('''Opening the app tracks home once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheApp(tester);
      await theScreensTrackedAre(tester, 'home');
      await noAnalyticsEventWasTracked(tester);
    }, tags: ['T-0053-AC4', 'smoke']);
    mcTestWidgets(
      '''Opening the characters list tracks its screen after home''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheApp(tester);
        await iTap(tester, 'Characters');
        await iSee(tester, 'Characters');
        await theScreensTrackedAre(tester, 'home, characters_list');
        await theScreenWasTracked(tester, 'characters_list');
        await noAnalyticsEventWasTracked(tester);
      },
      tags: ['T-0053-AC4'],
    );
    mcTestWidgets('''Going back to home tracks home again, in order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheApp(tester);
      await iTap(tester, 'Characters');
      await iSwipeBack(tester);
      await theScreensTrackedAre(tester, 'home, characters_list, home');
    }, tags: ['T-0053-AC4']);
  });
}
