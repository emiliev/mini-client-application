// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_character.dart';
import './step/i_scroll_the_profile_until_i_see.dart';
import './step/the_fact_reads.dart';

void main() {
  group('''A character without a bio, an origin or a team''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.paged_45');
      await theBackendServes(tester, 'comics.default');
    }

    mcTestWidgets(
      '''A synthetic character with no bio, origin or team shows no empty rows''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100000);
        await iSee(tester, 'Hero 01');
        await iDontSee(tester, 'Biography');
        await iScrollTheProfileUntilISee(tester, 'Details');
        await iDontSee(tester, 'Origin');
        await iDontSee(tester, 'Team');
        await theFactReads(tester, 'First appeared', '2000');
      },
      tags: ['T-0067-AC1'],
    );
  });
}
