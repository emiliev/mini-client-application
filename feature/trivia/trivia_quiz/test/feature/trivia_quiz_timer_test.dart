// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/milliseconds_pass.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_answer_after_milliseconds.dart';
import './step/i_ask_to_quit_the_round.dart';
import './step/i_go_to_the_next_question.dart';
import './step/i_keep_playing.dart';
import './step/i_open_the_round_of_seed.dart';
import './step/reduce_motion_is_on.dart';
import './step/the_app_lifecycle_becomes.dart';
import './step/the_choices_carry_the_marks.dart';
import './step/the_countdown_is_a_ring_around_the_number.dart';
import './step/the_countdown_is_the_number_only.dart';
import './step/the_countdown_shows_it_is_paused.dart';
import './step/the_question_is_open_with_seconds_left.dart';
import './step/the_question_shows.dart';
import './step/the_question_timed_out.dart';

void main() {
  group('''The countdown, under fake time''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'trivia.default');
    }

    mcTestWidgets(
      '''On <difficulty> the question times out at <limit> ms, not one millisecond before ('easy', 20, 20000, 19999)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await theQuestionIsOpenWithSecondsLeft(tester, 20);
        await millisecondsPass(tester, 19999);
        await theQuestionIsOpenWithSecondsLeft(tester, 1);
        await millisecondsPass(tester, 1);
        await theQuestionTimedOut(tester);
        await theAnalyticsEventWasTrackedWith(
          tester,
          'trivia_answer',
          const bdd.DataTable([
            ['key', 'json'],
            ['correct', 'false'],
            ['elapsed_bucket', '"timeout"'],
          ]),
        );
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''On <difficulty> the question times out at <limit> ms, not one millisecond before ('medium', 15, 15000, 14999)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'medium', 42);
        await theQuestionIsOpenWithSecondsLeft(tester, 15);
        await millisecondsPass(tester, 14999);
        await theQuestionIsOpenWithSecondsLeft(tester, 1);
        await millisecondsPass(tester, 1);
        await theQuestionTimedOut(tester);
        await theAnalyticsEventWasTrackedWith(
          tester,
          'trivia_answer',
          const bdd.DataTable([
            ['key', 'json'],
            ['correct', 'false'],
            ['elapsed_bucket', '"timeout"'],
          ]),
        );
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''On <difficulty> the question times out at <limit> ms, not one millisecond before ('hard', 10, 10000, 9999)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'hard', 42);
        await theQuestionIsOpenWithSecondsLeft(tester, 10);
        await millisecondsPass(tester, 9999);
        await theQuestionIsOpenWithSecondsLeft(tester, 1);
        await millisecondsPass(tester, 1);
        await theQuestionTimedOut(tester);
        await theAnalyticsEventWasTrackedWith(
          tester,
          'trivia_answer',
          const bdd.DataTable([
            ['key', 'json'],
            ['correct', 'false'],
            ['elapsed_bucket', '"timeout"'],
          ]),
        );
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''On <difficulty> a millisecond past the limit the question has timed out ('easy', 20001)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await millisecondsPass(tester, 20001);
        await theQuestionTimedOut(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''On <difficulty> a millisecond past the limit the question has timed out ('medium', 15001)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'medium', 42);
        await millisecondsPass(tester, 15001);
        await theQuestionTimedOut(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''On <difficulty> a millisecond past the limit the question has timed out ('hard', 10001)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'hard', 42);
        await millisecondsPass(tester, 10001);
        await theQuestionTimedOut(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''In the background (<state>) the countdown stops, and it resumes where it stopped ('inactive')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await millisecondsPass(tester, 5000);
        await theAppLifecycleBecomes(tester, 'inactive');
        await millisecondsPass(tester, 60000);
        await theAppLifecycleBecomes(tester, 'resumed');
        await theQuestionIsOpenWithSecondsLeft(tester, 15);
        await millisecondsPass(tester, 14999);
        await theQuestionIsOpenWithSecondsLeft(tester, 1);
        await millisecondsPass(tester, 1);
        await theQuestionTimedOut(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''In the background (<state>) the countdown stops, and it resumes where it stopped ('hidden')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await millisecondsPass(tester, 5000);
        await theAppLifecycleBecomes(tester, 'hidden');
        await millisecondsPass(tester, 60000);
        await theAppLifecycleBecomes(tester, 'resumed');
        await theQuestionIsOpenWithSecondsLeft(tester, 15);
        await millisecondsPass(tester, 14999);
        await theQuestionIsOpenWithSecondsLeft(tester, 1);
        await millisecondsPass(tester, 1);
        await theQuestionTimedOut(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''In the background (<state>) the countdown stops, and it resumes where it stopped ('paused')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await millisecondsPass(tester, 5000);
        await theAppLifecycleBecomes(tester, 'paused');
        await millisecondsPass(tester, 60000);
        await theAppLifecycleBecomes(tester, 'resumed');
        await theQuestionIsOpenWithSecondsLeft(tester, 15);
        await millisecondsPass(tester, 14999);
        await theQuestionIsOpenWithSecondsLeft(tester, 1);
        await millisecondsPass(tester, 1);
        await theQuestionTimedOut(tester);
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''A tap on the correct choice at the limit is a timeout, and no choice is marked as the player's''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await iAnswerAfterMilliseconds(tester, 'C', 20000);
        await theQuestionTimedOut(tester);
        await theChoicesCarryTheMarks(tester, '');
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets('''A judged answer marks the player's choice''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
      await iAnswerAfterMilliseconds(tester, 'W', 1000);
      await theChoicesCarryTheMarks(tester, 'cross');
      await iGoToTheNextQuestion(tester);
      await iAnswerAfterMilliseconds(tester, 'C', 1000);
      await theChoicesCarryTheMarks(tester, 'check');
    }, tags: ['T-0064-AC6']);
    mcTestWidgets(
      '''Time in the background does not count towards an answer''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await millisecondsPass(tester, 4000);
        await theAppLifecycleBecomes(tester, 'paused');
        await millisecondsPass(tester, 90000);
        await theAppLifecycleBecomes(tester, 'resumed');
        await iAnswerAfterMilliseconds(tester, 'C', 1000);
        await theQuestionShows(tester, 'Correct! +137');
      },
      tags: ['T-0064-AC6'],
    );
    mcTestWidgets(
      '''The countdown stops while the quit dialog is open, and Cancel resumes the round''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await millisecondsPass(tester, 5000);
        await iAskToQuitTheRound(tester);
        await iSee(tester, 'Quit this round?');
        await theCountdownShowsItIsPaused(tester);
        await millisecondsPass(tester, 60000);
        await iKeepPlaying(tester);
        await theQuestionIsOpenWithSecondsLeft(tester, 15);
        await iAnswerAfterMilliseconds(tester, 'C', 5000);
        await theQuestionShows(tester, 'Correct! +125');
      },
      tags: ['T-0064-AC3', 'T-0064-AC6'],
    );
    mcTestWidgets('''With reduce motion the countdown is the number only''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await reduceMotionIsOn(tester);
      await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
      await theCountdownIsTheNumberOnly(tester);
      await millisecondsPass(tester, 3000);
      await theQuestionIsOpenWithSecondsLeft(tester, 17);
      await theCountdownIsTheNumberOnly(tester);
    }, tags: ['T-0064-AC4']);
    mcTestWidgets(
      '''Without reduce motion the countdown is a ring around the number''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRoundOfSeed(tester, 'all', 'easy', 42);
        await theCountdownIsARingAroundTheNumber(tester);
      },
      tags: ['T-0064-AC4'],
    );
  });
}
