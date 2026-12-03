// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'trivia_quiz_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class TriviaQuizL10nDe extends TriviaQuizL10n {
  TriviaQuizL10nDe([String locale = 'de']) : super(locale);

  @override
  String get triviaSetupTitle => 'Trivia';

  @override
  String get triviaCategoryHeader => 'Kategorie';

  @override
  String get triviaDifficultyHeader => 'Schwierigkeit';

  @override
  String triviaQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fragen',
      one: '1 Frage',
    );
    return '$_temp0';
  }

  @override
  String triviaBest(int score) {
    return 'Bestwert $score';
  }

  @override
  String get triviaEasy => 'Leicht';

  @override
  String get triviaMedium => 'Mittel';

  @override
  String get triviaHard => 'Schwer';

  @override
  String triviaSecondsPerQuestion(int seconds) {
    return '$seconds s pro Frage';
  }

  @override
  String get triviaStart => 'Starten';

  @override
  String get triviaSetupError => 'Die Kategorien konnten nicht geladen werden.';

  @override
  String get triviaEmptyTitle => 'Noch kein Quiz';

  @override
  String get triviaEmpty => 'Es gibt noch keine Quiz-Kategorien.';

  @override
  String triviaQuestionOf(int number, int total) {
    return 'Frage $number von $total';
  }

  @override
  String get triviaQuit => 'Beenden';

  @override
  String get triviaQuitTitle => 'Diese Runde beenden?';

  @override
  String get triviaQuitMessage => 'Deine bisherigen Antworten gehen verloren.';

  @override
  String get triviaQuitConfirm => 'Beenden';

  @override
  String get triviaQuitCancel => 'Weiterspielen';

  @override
  String triviaSecondsLeft(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Noch $seconds Sekunden',
      one: 'Noch 1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String triviaStreak(int count) {
    return 'Serie $count';
  }

  @override
  String triviaScore(int score) {
    return 'Punkte $score';
  }

  @override
  String triviaCorrect(int points) {
    return 'Richtig! +$points';
  }

  @override
  String get triviaWrong => 'Falsch';

  @override
  String get triviaTimeUp => 'Zeit abgelaufen';

  @override
  String triviaAnswerWas(String answer) {
    return 'Die Antwort war $answer.';
  }

  @override
  String get triviaNext => 'Nächste Frage';

  @override
  String get triviaSeeResults => 'Zum Ergebnis';

  @override
  String get triviaHint => '50/50-Hinweis (−50 Punkte)';

  @override
  String get triviaRoundError => 'Diese Runde konnte nicht geladen werden.';

  @override
  String get triviaPaused => 'Pausiert';

  @override
  String get triviaResultsTitle => 'Ergebnis';

  @override
  String triviaCorrectCount(int correct, int total) {
    return '$correct von $total richtig';
  }

  @override
  String triviaBestScore(int score) {
    return 'Bestwert: $score';
  }

  @override
  String get triviaNewBest => 'Neuer Bestwert!';

  @override
  String get triviaSaving => 'Dein Ergebnis wird gespeichert …';

  @override
  String get triviaNotSaved => 'Dein Ergebnis wurde nicht gespeichert.';

  @override
  String get triviaSignedOut => 'Melde dich an, um dein Ergebnis zu speichern und deinen Bestwert zu sehen.';

  @override
  String get triviaSaveScore => 'Ergebnis speichern';

  @override
  String get triviaSigningIn => 'Warte auf deine Anmeldung.';

  @override
  String get triviaBreakdownTitle => 'Auswertung';

  @override
  String get triviaOutcomeCorrect => 'Richtig';

  @override
  String get triviaOutcomeWrong => 'Falsch';

  @override
  String get triviaOutcomeTimeout => 'Zeit abgelaufen';

  @override
  String triviaBreakdownSummary(int correct, int wrong, int timeout) {
    return '$correct richtig, $wrong falsch, $timeout abgelaufen';
  }

  @override
  String get triviaPointsTitle => 'Punkte pro Frage';

  @override
  String triviaPointsSummary(int total) {
    return 'Punkte für jede der $total Fragen';
  }

  @override
  String get triviaNoPoints => 'Keine Punkte in dieser Runde.';

  @override
  String triviaPoints(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points Punkte',
      one: '1 Punkt',
    );
    return '$_temp0';
  }

  @override
  String get triviaQuestionsTitle => 'Fragen';

  @override
  String get triviaAboutComic => 'Zu diesem Comic';

  @override
  String get triviaHintUsed => 'Hinweis genutzt';

  @override
  String get triviaPlayAgain => 'Nochmal spielen';
}
