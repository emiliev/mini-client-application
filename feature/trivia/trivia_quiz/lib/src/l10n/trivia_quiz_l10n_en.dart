// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'trivia_quiz_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TriviaQuizL10nEn extends TriviaQuizL10n {
  TriviaQuizL10nEn([String locale = 'en']) : super(locale);

  @override
  String get triviaSetupTitle => 'Trivia';

  @override
  String get triviaCategoryHeader => 'Category';

  @override
  String get triviaDifficultyHeader => 'Difficulty';

  @override
  String triviaQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0';
  }

  @override
  String triviaBest(int score) {
    return 'Best $score';
  }

  @override
  String get triviaEasy => 'Easy';

  @override
  String get triviaMedium => 'Medium';

  @override
  String get triviaHard => 'Hard';

  @override
  String triviaSecondsPerQuestion(int seconds) {
    return '$seconds s per question';
  }

  @override
  String get triviaStart => 'Start';

  @override
  String get triviaSetupError => 'The categories could not be loaded.';

  @override
  String get triviaEmptyTitle => 'No trivia yet';

  @override
  String get triviaEmpty => 'There are no trivia categories yet.';

  @override
  String triviaQuestionOf(int number, int total) {
    return 'Question $number of $total';
  }

  @override
  String get triviaQuit => 'Quit';

  @override
  String get triviaQuitTitle => 'Quit this round?';

  @override
  String get triviaQuitMessage => 'Your answers so far will be lost.';

  @override
  String get triviaQuitConfirm => 'Quit';

  @override
  String get triviaQuitCancel => 'Keep playing';

  @override
  String triviaSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds left',
      one: '1 second left',
    );
    return '$_temp0';
  }

  @override
  String triviaStreak(int count) {
    return 'Streak $count';
  }

  @override
  String triviaScore(int score) {
    return 'Score $score';
  }

  @override
  String triviaCorrect(int points) {
    return 'Correct! +$points';
  }

  @override
  String get triviaWrong => 'Wrong';

  @override
  String get triviaTimeUp => 'Time\'s up';

  @override
  String triviaAnswerWas(String answer) {
    return 'The answer was $answer.';
  }

  @override
  String get triviaNext => 'Next question';

  @override
  String get triviaSeeResults => 'See results';

  @override
  String get triviaHint => '50/50 hint (−50 points)';

  @override
  String get triviaRoundError => 'This round could not be loaded.';

  @override
  String get triviaPaused => 'Paused';

  @override
  String get triviaResultsTitle => 'Results';

  @override
  String triviaCorrectCount(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String triviaBestScore(int score) {
    return 'Best: $score';
  }

  @override
  String get triviaNewBest => 'New best!';

  @override
  String get triviaSaving => 'Saving your score…';

  @override
  String get triviaNotSaved => 'Your score was not saved.';

  @override
  String get triviaSignedOut => 'Sign in to save your score and see your best.';

  @override
  String get triviaSaveScore => 'Save your score';

  @override
  String get triviaSigningIn => 'Waiting for you to sign in.';

  @override
  String get triviaBreakdownTitle => 'Breakdown';

  @override
  String get triviaOutcomeCorrect => 'Correct';

  @override
  String get triviaOutcomeWrong => 'Wrong';

  @override
  String get triviaOutcomeTimeout => 'Timed out';

  @override
  String triviaBreakdownSummary(int correct, int wrong, int timeout) {
    return '$correct correct, $wrong wrong, $timeout timed out';
  }

  @override
  String get triviaPointsTitle => 'Points per question';

  @override
  String triviaPointsSummary(int total) {
    return 'Points for each of the $total questions';
  }

  @override
  String get triviaNoPoints => 'No points this round.';

  @override
  String triviaPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String get triviaQuestionsTitle => 'Questions';

  @override
  String get triviaAboutComic => 'About this comic';

  @override
  String get triviaHintUsed => 'Hint used';

  @override
  String get triviaPlayAgain => 'Play again';
}

/// The translations for English (`en_XA`).
class TriviaQuizL10nEnXa extends TriviaQuizL10nEn {
  TriviaQuizL10nEnXa(): super('en_XA');

  @override
  String get triviaSetupTitle => '[Ţŕíṽíà ~~]';

  @override
  String get triviaCategoryHeader => '[Çàţéĝóŕý ~~~]';

  @override
  String get triviaDifficultyHeader => '[Ðíƒƒíçúļţý ~~~~]';

  @override
  String triviaQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ǫúéšţíóñš',
      one: '1 ǫúéšţíóñ',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String triviaBest(int score) {
    return '[Ɓéšţ $score ~~~~]';
  }

  @override
  String get triviaEasy => '[Éàšý ~~]';

  @override
  String get triviaMedium => '[Ṁéðíúɱ ~~]';

  @override
  String get triviaHard => '[Ĥàŕð ~~]';

  @override
  String triviaSecondsPerQuestion(int seconds) {
    return '[$seconds š þéŕ ǫúéšţíóñ ~~~~~~~~~]';
  }

  @override
  String get triviaStart => '[Šţàŕţ ~~]';

  @override
  String get triviaSetupError => '[Ţĥé çàţéĝóŕíéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get triviaEmptyTitle => '[Ñó ţŕíṽíà ýéţ ~~~~~]';

  @override
  String get triviaEmpty => '[Ţĥéŕé àŕé ñó ţŕíṽíà çàţéĝóŕíéš ýéţ. ~~~~~~~~~~~~~~]';

  @override
  String triviaQuestionOf(int number, int total) {
    return '[Ǫúéšţíóñ $number óƒ $total ~~~~~~~~~~~]';
  }

  @override
  String get triviaQuit => '[Ǫúíţ ~~]';

  @override
  String get triviaQuitTitle => '[Ǫúíţ ţĥíš ŕóúñð? ~~~~~~]';

  @override
  String get triviaQuitMessage => '[Ýóúŕ àñšŵéŕš šó ƒàŕ ŵíļļ ƀé ļóšţ. ~~~~~~~~~~~~~]';

  @override
  String get triviaQuitConfirm => '[Ǫúíţ ~~]';

  @override
  String get triviaQuitCancel => '[Ķééþ þļàýíñĝ ~~~~]';

  @override
  String triviaSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds šéçóñðš ļéƒţ',
      one: '1 šéçóñð ļéƒţ',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String triviaStreak(int count) {
    return '[Šţŕéàķ $count ~~~~~]';
  }

  @override
  String triviaScore(int score) {
    return '[Šçóŕé $score ~~~~~]';
  }

  @override
  String triviaCorrect(int points) {
    return '[Çóŕŕéçţ! +$points ~~~~~~~]';
  }

  @override
  String get triviaWrong => '[Ŵŕóñĝ ~~]';

  @override
  String get triviaTimeUp => '[Ţíɱé\'š úþ ~~~]';

  @override
  String triviaAnswerWas(String answer) {
    return '[Ţĥé àñšŵéŕ ŵàš $answer. ~~~~~~~~~]';
  }

  @override
  String get triviaNext => '[Ñéẋţ ǫúéšţíóñ ~~~~~]';

  @override
  String get triviaSeeResults => '[Šéé ŕéšúļţš ~~~~]';

  @override
  String get triviaHint => '[50/50 ĥíñţ (−50 þóíñţš) ~~~~~~~~~]';

  @override
  String get triviaRoundError => '[Ţĥíš ŕóúñð çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~]';

  @override
  String get triviaPaused => '[Þàúšéð ~~]';

  @override
  String get triviaResultsTitle => '[Ŕéšúļţš ~~]';

  @override
  String triviaCorrectCount(int correct, int total) {
    return '[$correct óƒ $total çóŕŕéçţ ~~~~~~~~~~~]';
  }

  @override
  String triviaBestScore(int score) {
    return '[Ɓéšţ: $score ~~~~~]';
  }

  @override
  String get triviaNewBest => '[Ñéŵ ƀéšţ! ~~~]';

  @override
  String get triviaSaving => '[Šàṽíñĝ ýóúŕ šçóŕé… ~~~~~~~]';

  @override
  String get triviaNotSaved => '[Ýóúŕ šçóŕé ŵàš ñóţ šàṽéð. ~~~~~~~~~~]';

  @override
  String get triviaSignedOut => '[Šíĝñ íñ ţó šàṽé ýóúŕ šçóŕé àñð šéé ýóúŕ ƀéšţ. ~~~~~~~~~~~~~~~~~~]';

  @override
  String get triviaSaveScore => '[Šàṽé ýóúŕ šçóŕé ~~~~~~]';

  @override
  String get triviaSigningIn => '[Ŵàíţíñĝ ƒóŕ ýóú ţó šíĝñ íñ. ~~~~~~~~~~]';

  @override
  String get triviaBreakdownTitle => '[Ɓŕéàķðóŵñ ~~~]';

  @override
  String get triviaOutcomeCorrect => '[Çóŕŕéçţ ~~]';

  @override
  String get triviaOutcomeWrong => '[Ŵŕóñĝ ~~]';

  @override
  String get triviaOutcomeTimeout => '[Ţíɱéð óúţ ~~~]';

  @override
  String triviaBreakdownSummary(int correct, int wrong, int timeout) {
    return '[$correct çóŕŕéçţ, $wrong ŵŕóñĝ, $timeout ţíɱéð óúţ ~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get triviaPointsTitle => '[Þóíñţš þéŕ ǫúéšţíóñ ~~~~~~~]';

  @override
  String triviaPointsSummary(int total) {
    return '[Þóíñţš ƒóŕ éàçĥ óƒ ţĥé $total ǫúéšţíóñš ~~~~~~~~~~~~~~~~]';
  }

  @override
  String get triviaNoPoints => '[Ñó þóíñţš ţĥíš ŕóúñð. ~~~~~~~~]';

  @override
  String triviaPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points þóíñţš',
      one: '1 þóíñţ',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get triviaQuestionsTitle => '[Ǫúéšţíóñš ~~~]';

  @override
  String get triviaAboutComic => '[Àƀóúţ ţĥíš çóɱíç ~~~~~~]';

  @override
  String get triviaHintUsed => '[Ĥíñţ úšéð ~~~]';

  @override
  String get triviaPlayAgain => '[Þļàý àĝàíñ ~~~~]';
}
