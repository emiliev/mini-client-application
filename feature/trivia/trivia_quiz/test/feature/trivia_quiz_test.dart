// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/no_analytics_event_was_tracked.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/analytics/the_screens_tracked_are.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_holds_the_next.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_a_token_of.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_bearer_of.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/milliseconds_pass.dart';
import 'package:mc_test_steps/environment/signs_in_just_before_the_app_sends.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/interaction/i_confirm_the_dialog.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/every_question_showed_four_choices_and_a_countdown_of_seconds.dart';
import './step/i_answer_after_milliseconds.dart';
import './step/i_ask_to_quit_the_round.dart';
import './step/i_go_back.dart';
import './step/i_go_to_the_next_question.dart';
import './step/i_open_the_round_of_seed.dart';
import './step/i_open_the_round_of_seed_over_another_screen.dart';
import './step/i_open_the_trivia.dart';
import './step/i_pick_the_category_and_the_difficulty.dart';
import './step/i_play_again.dart';
import './step/i_play_the_answers.dart';
import './step/i_start_the_round.dart';
import './step/i_tap_the_comic_of_the_first_question_about_a_comic_twice_in_quick_succession.dart';
import './step/i_tap_the_hint_as_the_app_becomes_inactive.dart';
import './step/i_use_the_hint.dart';
import './step/no_category_shows_a_best_score.dart';
import './step/signing_in_is_cancelled.dart';
import './step/signing_in_succeeds_as.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_answers_were_tracked_with_the_buckets.dart';
import './step/the_app_lifecycle_becomes.dart';
import './step/the_app_was_asked_to_open_the_comic_of_the_first_question_about_a_comic_once.dart';
import './step/the_app_was_asked_to_sign_in_times.dart';
import './step/the_best_of_for_is.dart';
import './step/the_category_shows_the_best.dart';
import './step/the_experiment_is_in_variant.dart';
import './step/the_hint_is_not_offered.dart';
import './step/the_hint_is_offered.dart';
import './step/the_next_round_seeds_are.dart';
import './step/the_question_shows.dart';
import './step/the_question_shows_four_choices.dart';
import './step/the_question_shows_only_the_correct_choice_and_one_wrong_choice.dart';
import './step/the_questions_shown_were_those_of_the_round_of_seed_in_order.dart';
import './step/the_results_show_correct_and_the_score_the_server_saved.dart';
import './step/the_results_show_the_score_and_correct.dart';
import './step/the_results_show_the_score_as_the_new_best_of_for.dart';
import './step/the_round_shows_the_first_question_of_the_round_of_seed.dart';
import './step/the_screen_under_the_quiz_is_shown.dart';
import './step/the_setup_shows_the_categories.dart';
import './step/the_sign_in_sheet_answers_yes_but_nobody_is_signed_in.dart';

void main() {
  group('''Playing a trivia round''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'trivia.default');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''Characters / Easy: ten questions in turn, then the results with the score, the correct count and the best''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheTrivia(tester);
        await theSetupShowsTheCategories(
          tester,
          'All categories, Characters, Comics, Creators',
        );
        await theCategoryShowsTheBest(tester, 'characters', 1340);
        await iPickTheCategoryAndTheDifficulty(tester, 'characters', 'easy');
        await iStartTheRound(tester);
        await iPlayTheAnswers(tester, 'C1000 C1000 W0 C0 C0 C0 C2000 C0 C0 C0');
        await theQuestionsShownWereThoseOfTheRoundOfSeedInOrder(
          tester,
          'characters',
          'easy',
          42,
        );
        await everyQuestionShowedFourChoicesAndACountdownOfSeconds(tester, 20);
        await theResultsShowCorrectAndTheScoreTheServerSaved(tester, 9);
        await theResultsShowTheScoreAsTheNewBestOfFor(
          tester,
          'characters',
          'reader@mini-client.test',
        );
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'POST /v1/me/trivia/results',
        );
        await theBackendReceivedWithTheBearerOf(
          tester,
          'POST /v1/me/trivia/results',
          'reader@mini-client.test',
        );
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''Signed out, the setup shows no best and asks the server for none''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTrivia(tester);
        await theSetupShowsTheCategories(
          tester,
          'All categories, Characters, Comics, Creators',
        );
        await noCategoryShowsABestScore(tester);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'GET /v1/me/trivia/best',
        );
      },
      tags: ['T-0064-AC1'],
    );
    mcTestWidgets('''Back from the results, the setup shows the new best''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenTheTrivia(tester);
      await iPickTheCategoryAndTheDifficulty(tester, 'all', 'easy');
      await iStartTheRound(tester);
      await iPlayTheAnswers(tester, 'C1000 C0x9');
      await theResultsShowTheScoreAndCorrect(tester, 2622, 10);
      await iSee(tester, 'New best!');
      await iGoBack(tester);
      await theCategoryShowsTheBest(tester, 'all', 2622);
    }, tags: ['T-0064-AC1']);
    mcTestWidgets(
      '''Play again starts a new round of the same category and difficulty''',
      (tester) async {
        await bddSetUp(tester);
        await theNextRoundSeedsAre(tester, '42, 7');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheTrivia(tester);
        await iPickTheCategoryAndTheDifficulty(tester, 'comics', 'hard');
        await iStartTheRound(tester);
        await iPlayTheAnswers(tester, 'W1000 W0x9');
        await iPlayAgain(tester);
        await theRoundShowsTheFirstQuestionOfTheRoundOfSeed(
          tester,
          'comics',
          'hard',
          7,
        );
      },
      tags: ['T-0064-AC1'],
    );
    mcTestWidgets('''The best scores follow the session''', (tester) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenTheTrivia(tester);
      await theCategoryShowsTheBest(tester, 'all', 870);
      await signsInElsewhere(tester, 'collector@mini-client.test');
      await noCategoryShowsABestScore(tester);
      await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/me/trivia/best');
    }, tags: ['T-0064-AC1']);
    mcTestWidgets(
      '''A best-score answer for a session that is gone is read again for the current one''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendHoldsTheNext(tester, 'GET /v1/me/trivia/best');
        await iOpenTheTrivia(tester);
        await theAppSends(tester, 'GET /v1/me/trivia/best');
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await theBackendReleases(tester, 'GET /v1/me/trivia/best');
        await theCategoryShowsTheBest(tester, 'all', 870);
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/me/trivia/best',
        );
      },
      tags: ['T-0064-AC1'],
    );
    mcTestWidgets(
      '''A user switch right before the best scores are sent sends nothing under the old user''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'GET /v1/me/trivia/best',
        );
        await iOpenTheTrivia(tester);
        await theAppFinishesWritingToStorage(tester);
        await noCategoryShowsABestScore(tester);
        await theBackendReceivedWithTheBearerOf(
          tester,
          'GET /v1/me/trivia/best',
          'collector@mini-client.test',
        );
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/me/trivia/best',
        );
      },
      tags: ['T-0064-AC1'],
    );
    mcTestWidgets('''A double tap on Start opens one round''', (tester) async {
      await bddSetUp(tester);
      await theNextRoundSeedsAre(tester, '42, 7');
      await iOpenTheTrivia(tester);
      await iTapTwiceInQuickSuccession(tester, 'Start');
      await theRoundShowsTheFirstQuestionOfTheRoundOfSeed(
        tester,
        'all',
        'easy',
        42,
      );
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/trivia/rounds');
    }, tags: ['T-0064-AC1']);
    mcTestWidgets(
      '''A failed read of the best scores keeps the categories usable''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(
          tester,
          'GET /v1/me/trivia/best',
          'server_error',
        );
        await iOpenTheTrivia(tester);
        await theSetupShowsTheCategories(
          tester,
          'All categories, Characters, Comics, Creators',
        );
        await noCategoryShowsABestScore(tester);
      },
      tags: ['T-0064-AC1'],
    );
    mcTestWidgets('''The categories fail, and Retry recovers''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendRunsTheScenario(tester, 'trivia.server_error');
      await iOpenTheTrivia(tester);
      await iSee(tester, 'The categories could not be loaded.');
      await iSee(tester, 'The server had a problem. Please try again later.');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await theSetupShowsTheCategories(
        tester,
        'All categories, Characters, Comics, Creators',
      );
    }, tags: ['T-0064-AC2']);
    mcTestWidgets('''With no categories, the setup shows the empty state''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendRunsTheScenario(tester, 'trivia.empty');
      await iOpenTheTrivia(tester);
      await iSee(tester, 'No trivia yet');
      await iSee(tester, 'There are no trivia categories yet.');
    }, tags: ['T-0064-AC2']);
    mcTestWidgets('''The round fails to load, and Retry plays it''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/trivia/rounds',
        'server_error',
      );
      await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
      await iSee(tester, 'This round could not be loaded.');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await theRoundShowsTheFirstQuestionOfTheRoundOfSeed(
        tester,
        'all',
        'easy',
        42,
      );
    }, tags: ['T-0064-AC2']);
    mcTestWidgets(
      '''A failed save shows the local score, not saved, and Retry saves exactly once''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(
          tester,
          'POST /v1/me/trivia/results',
          'server_error',
        );
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 C0 W0x8');
        await theResultsShowTheScoreAndCorrect(tester, 325, 2);
        await iSee(
          tester,
          'Your score was not saved. The server had a problem. Please try again later.',
        );
        await theBackendRecovers(tester);
        await iTapTwiceInQuickSuccession(tester, 'Retry');
        await theResultsShowTheScoreAndCorrect(tester, 325, 2);
        await iSee(tester, 'Best: 870');
        await iDontSee(tester, 'New best!');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'POST /v1/me/trivia/results',
        );
        await theBestOfForIs(tester, 'reader@mini-client.test', 'all', 870);
      },
      tags: ['T-0064-AC2'],
    );
    mcTestWidgets(
      '''Quitting asks first, and Confirm goes back to the setup''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTrivia(tester);
        await iStartTheRound(tester);
        await millisecondsPass(tester, 1000);
        await iAskToQuitTheRound(tester);
        await iSee(tester, 'Quit this round?');
        await iConfirmTheDialog(tester);
        await theSetupShowsTheCategories(
          tester,
          'All categories, Characters, Comics, Creators',
        );
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets('''Opened at a round, confirming quit leaves the quiz''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRoundOfSeedOverAnotherScreen(tester, 'all', 'easy', 42);
      await millisecondsPass(tester, 3000);
      await iAskToQuitTheRound(tester);
      await iConfirmTheDialog(tester);
      await theScreenUnderTheQuizIsShown(tester);
    }, tags: ['T-0064-AC3']);
    mcTestWidgets(
      '''Quitting while the round loads leaves at once, with no dialog''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/trivia/rounds');
        await iOpenTheRoundOfSeedOverAnotherScreen(tester, 'all', 'easy', 42);
        await iAskToQuitTheRound(tester);
        await iDontSee(tester, 'Quit this round?');
        await theScreenUnderTheQuizIsShown(tester);
        await theBackendReleases(tester, 'GET /v1/trivia/rounds');
        await theScreenUnderTheQuizIsShown(tester);
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''Quitting a round started from the setup while it loads drops the round when it arrives''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/trivia/rounds');
        await iOpenTheTrivia(tester);
        await iStartTheRound(tester);
        await millisecondsPass(tester, 1000);
        await iAskToQuitTheRound(tester);
        await theBackendReleases(tester, 'GET /v1/trivia/rounds');
        await theSetupShowsTheCategories(
          tester,
          'All categories, Characters, Comics, Creators',
        );
        await noAnalyticsEventWasTracked(tester);
        await noErrorWasReported(tester);
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''Signed out, Save your score asks to sign in and saves for that user''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 W0x9');
        await iSee(tester, 'Sign in to save your score and see your best.');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'POST /v1/me/trivia/results',
        );
        await iTap(tester, 'Save your score');
        await theAppWasAskedToSignInTimes(tester, 1);
        await iSee(tester, 'Waiting for you to sign in.');
        await signingInSucceedsAs(tester, 'collector@mini-client.test');
        await iSee(tester, 'Best: 150');
        await iSee(tester, 'New best!');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'POST /v1/me/trivia/results',
        );
        await theBackendReceivedWithTheBearerOf(
          tester,
          'POST /v1/me/trivia/results',
          'collector@mini-client.test',
        );
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets('''Signed out, backing out of signing in saves nothing''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
      await iPlayTheAnswers(tester, 'C0 W0x9');
      await iTapTwiceInQuickSuccession(tester, 'Save your score');
      await theAppWasAskedToSignInTimes(tester, 1);
      await signingInIsCancelled(tester);
      await iSee(tester, 'Sign in to save your score and see your best.');
      await theBackendReceivedRequestsFor(
        tester,
        0,
        'POST /v1/me/trivia/results',
      );
    }, tags: ['T-0064-AC3']);
    mcTestWidgets(
      '''Signed out, a sign-in elsewhere and then backing out of the sheet saves nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 W0x9');
        await iTap(tester, 'Save your score');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await signingInIsCancelled(tester);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'POST /v1/me/trivia/results',
        );
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''Signed out, a sign-in answer of yes with nobody signed in saves nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0 W0x9');
        await iTap(tester, 'Save your score');
        await theSignInSheetAnswersYesButNobodyIsSignedIn(tester);
        await iSee(tester, 'Sign in to save your score and see your best.');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'POST /v1/me/trivia/results',
        );
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''A user switch while the result is on its way drops the answer, and Retry saves for the new user''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendHoldsTheNext(tester, 'POST /v1/me/trivia/results');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0x10');
        await theAppSends(tester, 'POST /v1/me/trivia/results');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theBackendReleases(tester, 'POST /v1/me/trivia/results');
        await iSee(tester, 'Your score was not saved. Something went wrong.');
        await iDontSee(tester, 'Best: 2625');
        await theBackendReceivedWithATokenOf(
          tester,
          'POST /v1/me/trivia/results',
          'reader@mini-client.test',
        );
        await iTap(tester, 'Retry');
        await iSee(tester, 'Best: 2625');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'POST /v1/me/trivia/results',
        );
        await theBestOfForIs(tester, 'collector@mini-client.test', 'all', 2625);
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''A user switch right before the result is sent sends nothing under the old user, and Retry saves for the new one''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'POST /v1/me/trivia/results',
        );
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'C0x10');
        await theAppFinishesWritingToStorage(tester);
        await iSee(tester, 'Your score was not saved. Something went wrong.');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'POST /v1/me/trivia/results',
        );
        await iTap(tester, 'Retry');
        await iSee(tester, 'Best: 2625');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'POST /v1/me/trivia/results',
        );
        await theBackendReceivedWithTheBearerOf(
          tester,
          'POST /v1/me/trivia/results',
          'collector@mini-client.test',
        );
        await theBestOfForIs(tester, 'reader@mini-client.test', 'all', 870);
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''A question about a comic opens it once, even on a double tap''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iPlayTheAnswers(tester, 'W0x10');
        await iTapTheComicOfTheFirstQuestionAboutAComicTwiceInQuickSuccession(
          tester,
        );
        await theAppWasAskedToOpenTheComicOfTheFirstQuestionAboutAComicOnce(
          tester,
        );
      },
      tags: ['T-0064-AC3'],
    );
    mcTestWidgets(
      '''The round is tracked: started, each answer, finished, and the three screens''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTrivia(tester);
        await iPickTheCategoryAndTheDifficulty(tester, 'creators', 'hard');
        await iStartTheRound(tester);
        await iPlayTheAnswers(
          tester,
          'C1000 C9000 W0 N0 C2600 C5000 C7500 C0 W0 C0',
        );
        await theAnalyticsEventWasTrackedWith(
          tester,
          'trivia_round_started',
          const bdd.DataTable([
            ['key', 'json'],
            ['category', '"creators"'],
            ['difficulty', '"hard"'],
          ]),
        );
        await theAnswersWereTrackedWithTheBuckets(
          tester,
          'q1 q4 q1 timeout q2 q3 q4 q1 q1 q1',
        );
        await theAnalyticsEventWasTrackedWith(
          tester,
          'trivia_round_finished',
          const bdd.DataTable([
            ['key', 'json'],
            ['score', '1099'],
          ]),
        );
        await theScreensTrackedAre(
          tester,
          'trivia_setup, trivia_play, trivia_results',
        );
      },
      tags: ['T-0064-AC1', 'T-0064-AC7'],
    );
    mcTestWidgets(
      '''With the hint experiment on, the 50/50 hint hides two wrong choices once per round''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iUseTheHint(tester);
        await theQuestionShowsOnlyTheCorrectChoiceAndOneWrongChoice(tester);
        await theHintIsNotOffered(tester);
        await iAnswerAfterMilliseconds(tester, 'C', 0);
        await theQuestionShows(tester, 'Correct! +100');
        await theQuestionShows(tester, 'Hint used');
        await iGoToTheNextQuestion(tester);
        await theHintIsNotOffered(tester);
        await theQuestionShowsFourChoices(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''A hint asked for as the app leaves the foreground does nothing, and is still there on return''',
      (tester) async {
        await bddSetUp(tester);
        await theExperimentIsInVariant(tester, 'trivia_hint', 'hint');
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iTapTheHintAsTheAppBecomesInactive(tester);
        await theQuestionShowsFourChoices(tester);
        await theAppLifecycleBecomes(tester, 'resumed');
        await theHintIsOffered(tester);
        await iUseTheHint(tester);
        await theQuestionShowsOnlyTheCorrectChoiceAndOneWrongChoice(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets('''Without the hint experiment there is no hint''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
      await theHintIsNotOffered(tester);
    }, tags: ['T-0064-AC6']);
  });
}
