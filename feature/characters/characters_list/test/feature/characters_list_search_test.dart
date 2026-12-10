// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_steps/interaction/i_tap_the_icon_button.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_characters_list.dart';
import './step/i_tap_the_icon_button_twice_in_quick_succession.dart';
import './step/the_app_was_asked_to_open_the_search.dart';

void main() {
  group('''Opening the search from the characters list''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
    }

    mcTestWidgets(
      '''The search action asks the app to open the search exactly once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCharactersList(tester);
        await iTapTheIconButton(tester, 'Search characters');
        await theAppWasAskedToOpenTheSearch(tester);
      },
      tags: ['T-0071-AC4'],
    );
    mcTestWidgets('''A double tap on the search action opens it once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCharactersList(tester);
      await iTapTheIconButtonTwiceInQuickSuccession(
        tester,
        'Search characters',
      );
      await theAppWasAskedToOpenTheSearch(tester);
    }, tags: ['T-0071-AC4']);
    mcTestWidgets(
      '''The search action is German in German and does not overflow at twice the text size''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 2);
        await iOpenTheCharactersList(tester);
        await iTapTheIconButton(tester, 'Figuren suchen');
        await theAppWasAskedToOpenTheSearch(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0071-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The search action reads in the pseudo-locale without overflow''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenTheCharactersList(tester);
        await iTapTheIconButton(tester, '[Šéàŕçĥ çĥàŕàçţéŕš ~~~~~~]');
        await theAppWasAskedToOpenTheSearch(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0071-AC4', 'l10n'],
    );
  });
}
