// GENERATED CODE - DO NOT MODIFY BY HAND (bdd_suite_main @@//feature/trivia/trivia_quiz:bdd_test_main)
// ignore_for_file: type=lint
import 'package:flutter_test/flutter_test.dart';
import 'util/trivia_quiz_env.dart' as bdd_setup;
import 'trivia_quiz_l10n_test.dart' as t0;
import 'trivia_quiz_scoring_test.dart' as t1;
import 'trivia_quiz_test.dart' as t2;
import 'trivia_quiz_timer_test.dart' as t3;

void main() {
  setUpAll(bdd_setup.bddSetUpAll);
  group('trivia_quiz_l10n', t0.main);
  group('trivia_quiz_scoring', t1.main);
  group('trivia_quiz', t2.main);
  group('trivia_quiz_timer', t3.main);
}
