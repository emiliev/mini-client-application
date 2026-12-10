// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/errors_were_reported.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/backend/the_backend_holds_the_next.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_round_of_seed.dart';
import './step/i_play_the_answers.dart';
import './step/the_experiment_is_in_variant.dart';
import './step/the_points_per_question_are.dart';
import './step/the_questions_shown_were_those_of_the_round_of_seed_in_order.dart';
import './step/the_result_was_saved_with_the_answers.dart';
import './step/the_results_show_the_score_and_correct.dart';
import './step/the_server_scores_every_round.dart';

void main() {
  group('''Scoring a round, exactly as the server does''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'trivia.default');
      await theBackendServes(tester, 'identity.default');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
    }

    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E1', 'easy', 'C0 W0x9', 150, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 150, 1);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 150, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C0 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E2', 'easy', 'C5000 W0x9', 137, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C5000 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 137, 1);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 137, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C5000 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E3', 'easy', 'C10000 W0x9', 125, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C10000 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 125, 1);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 125, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C10000 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E4', 'easy', 'C19999 W0x9', 100, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C19999 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 100, 1);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 100, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C19999 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E5', 'easy', 'C20000 W0x9', 0, 0)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C20000 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await theResultWasSavedWithTheAnswers(tester, 'C20000 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E6', 'easy', 'C20001 W0x9', 0, 0)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C20001 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await theResultWasSavedWithTheAnswers(tester, 'C20001 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E7', 'medium', 'C7000 W0x9', 126, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'medium', 42);
        await iPlayTheAnswers(tester, 'C7000 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 126, 1);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 126, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C7000 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E8', 'hard', 'C3333 W0x9', 133, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'hard', 42);
        await iPlayTheAnswers(tester, 'C3333 W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 133, 1);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 133, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C3333 W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E9', 'easy', 'W0x10', 0, 0)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'W0x10');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await theResultWasSavedWithTheAnswers(tester, 'W0x10');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E10', 'easy', 'N0x10', 0, 0)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'N0x10');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 0, 0);
        await theResultWasSavedWithTheAnswers(tester, 'N0x10');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E11', 'easy', 'C0 C0 W0x8', 325, 2)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 C0 W0x8');
        await theResultsShowTheScoreAndCorrect(tester, 325, 2);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 325, 2);
        await theResultWasSavedWithTheAnswers(tester, 'C0 C0 W0x8');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E12', 'easy', 'C0 C0 C0 W0 C0 C0 N0 C0 C0 C0', 1375, 8)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 C0 C0 W0 C0 C0 N0 C0 C0 C0');
        await theResultsShowTheScoreAndCorrect(tester, 1375, 8);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 1375, 8);
        await theResultWasSavedWithTheAnswers(
          tester,
          'C0 C0 C0 W0 C0 C0 N0 C0 C0 C0',
        );
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E13', 'easy', 'C0x10', 2625, 10)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0x10');
        await theResultsShowTheScoreAndCorrect(tester, 2625, 10);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 2625, 10);
        await theResultWasSavedWithTheAnswers(tester, 'C0x10');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E14', 'hard', 'C1000 C2000 C3000 W0x7', 495, 3)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'hard', 42);
        await iPlayTheAnswers(tester, 'C1000 C2000 C3000 W0x7');
        await theResultsShowTheScoreAndCorrect(tester, 495, 3);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 495, 3);
        await theResultWasSavedWithTheAnswers(tester, 'C1000 C2000 C3000 W0x7');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E15', 'medium', 'C14999x10', 2125, 10)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'medium', 42);
        await iPlayTheAnswers(tester, 'C14999x10');
        await theResultsShowTheScoreAndCorrect(tester, 2125, 10);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 2125, 10);
        await theResultWasSavedWithTheAnswers(tester, 'C14999x10');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E16', 'easy', 'C0 C20000 C0 C0 W0x6', 475, 3)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 C20000 C0 C0 W0x6');
        await theResultsShowTheScoreAndCorrect(tester, 475, 3);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 475, 3);
        await theResultWasSavedWithTheAnswers(tester, 'C0 C20000 C0 C0 W0x6');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: the answers <answers> on <difficulty> score <score> with <correct> correct, locally and on the server ('E17', 'easy', 'C0 C0 W19999 C0 W0x6', 475, 3)''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 C0 W19999 C0 W0x6');
        await theResultsShowTheScoreAndCorrect(tester, 475, 3);
        await iSee(tester, 'Saving your score…');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 475, 3);
        await theResultWasSavedWithTheAnswers(tester, 'C0 C0 W19999 C0 W0x6');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: with the 50/50 hint, the answers <answers> on <difficulty> score <score>, locally and on the server ('H1', 'easy', 'C0h W0x9', 100, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0h W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 100, 1);
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 100, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C0h W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: with the 50/50 hint, the answers <answers> on <difficulty> score <score>, locally and on the server ('H2', 'easy', 'C0 C0h C0 W0x7', 475, 3)''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 C0h C0 W0x7');
        await theResultsShowTheScoreAndCorrect(tester, 475, 3);
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 475, 3);
        await theResultWasSavedWithTheAnswers(tester, 'C0 C0h C0 W0x7');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: with the 50/50 hint, the answers <answers> on <difficulty> score <score>, locally and on the server ('H3', 'easy', 'W0h C0 W0x8', 150, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'W0h C0 W0x8');
        await theResultsShowTheScoreAndCorrect(tester, 150, 1);
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 150, 1);
        await theResultWasSavedWithTheAnswers(tester, 'W0h C0 W0x8');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: with the 50/50 hint, the answers <answers> on <difficulty> score <score>, locally and on the server ('H4', 'hard', 'C9999h W0x9', 50, 1)''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'hard', 42);
        await iPlayTheAnswers(tester, 'C9999h W0x9');
        await theResultsShowTheScoreAndCorrect(tester, 50, 1);
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 50, 1);
        await theResultWasSavedWithTheAnswers(tester, 'C9999h W0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''<id>: with the 50/50 hint, the answers <answers> on <difficulty> score <score>, locally and on the server ('H5', 'easy', 'N0h C0x9', 2250, 9)''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'N0h C0x9');
        await theResultsShowTheScoreAndCorrect(tester, 2250, 9);
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await theResultsShowTheScoreAndCorrect(tester, 2250, 9);
        await theResultWasSavedWithTheAnswers(tester, 'N0h C0x9');
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''Seed 42 gives the same round every time, and the engine's score is the server's''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'characters', 'medium', 42);
        await iPlayTheAnswers(tester, 'C0 W0 C1500 N0 C0 C0 W0 C0 C7000 C0');
        await theQuestionsShownWereThoseOfTheRoundOfSeedInOrder(
          tester,
          'characters',
          'medium',
          42,
        );
        await theResultsShowTheScoreAndCorrect(tester, 1121, 7);
        await theResultWasSavedWithTheAnswers(
          tester,
          'C0 W0 C1500 N0 C0 C0 W0 C0 C7000 C0',
        );
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''When the server's score differs from the engine's, the server's is shown and the mismatch is reported once''',
      (tester) async {
        await bddSetUp(tester);
        await theServerScoresEveryRound(tester, 999);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0x10');
        await theResultsShowTheScoreAndCorrect(tester, 999, 10);
        await thePointsPerQuestionAre(tester, '999 0 0 0 0 0 0 0 0 0');
        await errorsWereReported(tester, 1);
      },
      tags: ['T-0064-AC6'],
    );
  });
}
