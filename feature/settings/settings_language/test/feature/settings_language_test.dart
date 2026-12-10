// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_language.dart';
import './step/the_english_page_was_opened_time.dart';
import './step/the_german_page_was_opened_time.dart';

void main() {
  group('''Language''', () {
    mcTestWidgets('''The index shows its title and its rows''', (tester) async {
      await iOpenTheLanguage(tester);
      await iSee(tester, 'Language');
      await iSee(tester, 'English');
      await iSee(tester, 'German');
    }, tags: ['MC-settings_language-01', 'smoke']);
    mcTestWidgets('''A tap on a row asks the app to open it once''', (
      tester,
    ) async {
      await iOpenTheLanguage(tester);
      await iTap(tester, 'German');
      await theGermanPageWasOpenedTime(tester, 1);
      await theEnglishPageWasOpenedTime(tester, 0);
    }, tags: ['MC-settings_language-02']);
    mcTestWidgets('''In German the rows come from the German strings''', (
      tester,
    ) async {
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheLanguage(tester);
      await iSee(tester, 'Sprache');
      await iSee(tester, 'Englisch');
    }, tags: ['MC-settings_language-03']);
  });
}
