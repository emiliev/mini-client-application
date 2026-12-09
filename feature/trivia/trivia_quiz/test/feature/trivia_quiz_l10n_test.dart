// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_answer_after_milliseconds.dart';
import './step/i_ask_to_quit_the_round.dart';
import './step/i_go_to_the_next_question.dart';
import './step/i_open_the_round_of_seed.dart';
import './step/i_open_the_trivia.dart';
import './step/i_play_the_answers.dart';
import './step/i_start_the_round.dart';
import './step/the_question_shows.dart';

void main() {
  group('''The quiz in German and in the pseudo-locale''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'trivia.default');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''In German at <scale>x every page reads German and nothing overflows (1)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheTrivia(tester);
        await iSee(tester, 'Kategorie');
        await iSee(tester, 'Schwierigkeit');
        await iSee(tester, 'Bestwert 870');
        await nothingOverflows(tester);
        await iStartTheRound(tester);
        await iAnswerAfterMilliseconds(tester, 'W', 1000);
        await iSee(tester, 'Frage 1 von 10');
        await theQuestionShows(tester, 'Falsch');
        await nothingOverflows(tester);
        await iGoToTheNextQuestion(tester);
        await iPlayTheAnswers(tester, 'C0 W0x8');
        await iSee(tester, 'Ergebnis');
        await iSee(tester, '1 von 10 richtig');
        await iSee(tester, 'Bestwert: 870');
        await nothingOverflows(tester);
      },
      tags: ['T-0064-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German at <scale>x every page reads German and nothing overflows (2)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheTrivia(tester);
        await iSee(tester, 'Kategorie');
        await iSee(tester, 'Schwierigkeit');
        await iSee(tester, 'Bestwert 870');
        await nothingOverflows(tester);
        await iStartTheRound(tester);
        await iAnswerAfterMilliseconds(tester, 'W', 1000);
        await iSee(tester, 'Frage 1 von 10');
        await theQuestionShows(tester, 'Falsch');
        await nothingOverflows(tester);
        await iGoToTheNextQuestion(tester);
        await iPlayTheAnswers(tester, 'C0 W0x8');
        await iSee(tester, 'Ergebnis');
        await iSee(tester, '1 von 10 richtig');
        await iSee(tester, 'Bestwert: 870');
        await nothingOverflows(tester);
      },
      tags: ['T-0064-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x nothing overflows on any page (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iOpenTheTrivia(tester);
        await iSee(tester, '[Çàţéĝóŕý ~~~]');
        await nothingOverflows(tester);
        await iStartTheRound(tester);
        await iAnswerAfterMilliseconds(tester, 'C', 1000);
        await nothingOverflows(tester);
        await iGoToTheNextQuestion(tester);
        await iPlayTheAnswers(tester, 'W0 N0 W0x7');
        await iSee(tester, '[Šàṽé ýóúŕ šçóŕé ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0064-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale at <scale>x nothing overflows on any page (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenTheTrivia(tester);
        await iSee(tester, '[Çàţéĝóŕý ~~~]');
        await nothingOverflows(tester);
        await iStartTheRound(tester);
        await iAnswerAfterMilliseconds(tester, 'C', 1000);
        await nothingOverflows(tester);
        await iGoToTheNextQuestion(tester);
        await iPlayTheAnswers(tester, 'W0 N0 W0x7');
        await iSee(tester, '[Šàṽé ýóúŕ šçóŕé ~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0064-AC4', 'l10n'],
    );
    mcTestWidgets('''In German the quit dialog reads German''', (tester) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
      await iAskToQuitTheRound(tester);
      await iSee(tester, 'Diese Runde beenden?');
      await iSee(tester, 'Weiterspielen');
      await nothingOverflows(tester);
    }, tags: ['T-0064-AC4', 'l10n']);
  });
}
