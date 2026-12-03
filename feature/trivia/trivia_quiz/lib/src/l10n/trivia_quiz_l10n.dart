import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'trivia_quiz_l10n_de.dart';
import 'trivia_quiz_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of TriviaQuizL10n
/// returned by `TriviaQuizL10n.of(context)`.
///
/// Applications need to include `TriviaQuizL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/trivia_quiz_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: TriviaQuizL10n.localizationsDelegates,
///   supportedLocales: TriviaQuizL10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the TriviaQuizL10n.supportedLocales
/// property.
abstract class TriviaQuizL10n {
  TriviaQuizL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static TriviaQuizL10n of(BuildContext context) {
    return Localizations.of<TriviaQuizL10n>(context, TriviaQuizL10n)!;
  }

  static const LocalizationsDelegate<TriviaQuizL10n> delegate = _TriviaQuizL10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('en', 'XA')
  ];

  /// The setup page's app bar title.
  ///
  /// In en, this message translates to:
  /// **'Trivia'**
  String get triviaSetupTitle;

  /// Header of the category list on the setup page.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get triviaCategoryHeader;

  /// Header of the difficulty choice on the setup page.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get triviaDifficultyHeader;

  /// How many questions a category holds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question} other{{count} questions}}'**
  String triviaQuestionCount(int count);

  /// A category's best score of the signed-in user, on the setup page.
  ///
  /// In en, this message translates to:
  /// **'Best {score}'**
  String triviaBest(int score);

  /// The easy difficulty.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get triviaEasy;

  /// The medium difficulty.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get triviaMedium;

  /// The hard difficulty.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get triviaHard;

  /// The time limit of a difficulty, under its name.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s per question'**
  String triviaSecondsPerQuestion(int seconds);

  /// Starts a round of the chosen category and difficulty.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get triviaStart;

  /// Title of the setup page's error.
  ///
  /// In en, this message translates to:
  /// **'The categories could not be loaded.'**
  String get triviaSetupError;

  /// Title of the setup page when there are no categories.
  ///
  /// In en, this message translates to:
  /// **'No trivia yet'**
  String get triviaEmptyTitle;

  /// Message of the setup page when there are no categories.
  ///
  /// In en, this message translates to:
  /// **'There are no trivia categories yet.'**
  String get triviaEmpty;

  /// The play page's title.
  ///
  /// In en, this message translates to:
  /// **'Question {number} of {total}'**
  String triviaQuestionOf(int number, int total);

  /// Accessible label of the play page's close button.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get triviaQuit;

  /// Title of the dialog that confirms quitting a round.
  ///
  /// In en, this message translates to:
  /// **'Quit this round?'**
  String get triviaQuitTitle;

  /// Message of the dialog that confirms quitting a round.
  ///
  /// In en, this message translates to:
  /// **'Your answers so far will be lost.'**
  String get triviaQuitMessage;

  /// Confirms quitting a round.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get triviaQuitConfirm;

  /// Cancels quitting a round.
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get triviaQuitCancel;

  /// Screen-reader label of the countdown.
  ///
  /// In en, this message translates to:
  /// **'{seconds, plural, =1{1 second left} other{{seconds} seconds left}}'**
  String triviaSecondsLeft(int seconds);

  /// How many correct answers in a row.
  ///
  /// In en, this message translates to:
  /// **'Streak {count}'**
  String triviaStreak(int count);

  /// The score so far, on the play page.
  ///
  /// In en, this message translates to:
  /// **'Score {score}'**
  String triviaScore(int score);

  /// Feedback after a correct answer, with its points.
  ///
  /// In en, this message translates to:
  /// **'Correct! +{points}'**
  String triviaCorrect(int points);

  /// Feedback after a wrong answer.
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get triviaWrong;

  /// Feedback after a question timed out.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up'**
  String get triviaTimeUp;

  /// Feedback after a wrong answer or a timeout.
  ///
  /// In en, this message translates to:
  /// **'The answer was {answer}.'**
  String triviaAnswerWas(String answer);

  /// Moves on to the next question.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get triviaNext;

  /// After the last question: shows the results.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get triviaSeeResults;

  /// Hides two wrong choices once per round; a correct answer then earns 50 points less.
  ///
  /// In en, this message translates to:
  /// **'50/50 hint (−50 points)'**
  String get triviaHint;

  /// Title of the play page's error.
  ///
  /// In en, this message translates to:
  /// **'This round could not be loaded.'**
  String get triviaRoundError;

  /// Shown over the countdown while it is paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get triviaPaused;

  /// The results page's app bar title.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get triviaResultsTitle;

  /// How many answers of the round were correct.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} correct'**
  String triviaCorrectCount(int correct, int total);

  /// The best score of the round's category.
  ///
  /// In en, this message translates to:
  /// **'Best: {score}'**
  String triviaBestScore(int score);

  /// The round beat the best score of its category.
  ///
  /// In en, this message translates to:
  /// **'New best!'**
  String get triviaNewBest;

  /// While the result is sent.
  ///
  /// In en, this message translates to:
  /// **'Saving your score…'**
  String get triviaSaving;

  /// The result could not be saved.
  ///
  /// In en, this message translates to:
  /// **'Your score was not saved.'**
  String get triviaNotSaved;

  /// Signed out, on the results page.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your score and see your best.'**
  String get triviaSignedOut;

  /// Signed out: asks to sign in and saves the result.
  ///
  /// In en, this message translates to:
  /// **'Save your score'**
  String get triviaSaveScore;

  /// While the app signs someone in to save the result.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you to sign in.'**
  String get triviaSigningIn;

  /// Header of the results' charts.
  ///
  /// In en, this message translates to:
  /// **'Breakdown'**
  String get triviaBreakdownTitle;

  /// Donut segment and question row: a correct answer.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get triviaOutcomeCorrect;

  /// Donut segment and question row: a wrong answer.
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get triviaOutcomeWrong;

  /// Donut segment and question row: a question that timed out.
  ///
  /// In en, this message translates to:
  /// **'Timed out'**
  String get triviaOutcomeTimeout;

  /// Screen-reader summary of the outcome donut.
  ///
  /// In en, this message translates to:
  /// **'{correct} correct, {wrong} wrong, {timeout} timed out'**
  String triviaBreakdownSummary(int correct, int wrong, int timeout);

  /// Header of the points bar chart.
  ///
  /// In en, this message translates to:
  /// **'Points per question'**
  String get triviaPointsTitle;

  /// Screen-reader summary of the points bar chart.
  ///
  /// In en, this message translates to:
  /// **'Points for each of the {total} questions'**
  String triviaPointsSummary(int total);

  /// The points chart when every answer scored 0.
  ///
  /// In en, this message translates to:
  /// **'No points this round.'**
  String get triviaNoPoints;

  /// A question's points in the question list.
  ///
  /// In en, this message translates to:
  /// **'{points, plural, =1{1 point} other{{points} points}}'**
  String triviaPoints(int points);

  /// Header of the question list on the results page.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get triviaQuestionsTitle;

  /// Opens the comic a question is about.
  ///
  /// In en, this message translates to:
  /// **'About this comic'**
  String get triviaAboutComic;

  /// A question on which the 50/50 hint was used.
  ///
  /// In en, this message translates to:
  /// **'Hint used'**
  String get triviaHintUsed;

  /// A new round of the same category and difficulty.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get triviaPlayAgain;
}

class _TriviaQuizL10nDelegate extends LocalizationsDelegate<TriviaQuizL10n> {
  const _TriviaQuizL10nDelegate();

  @override
  Future<TriviaQuizL10n> load(Locale locale) {
    return SynchronousFuture<TriviaQuizL10n>(lookupTriviaQuizL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_TriviaQuizL10nDelegate old) => false;
}

TriviaQuizL10n lookupTriviaQuizL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return TriviaQuizL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return TriviaQuizL10nDe();
    case 'en': return TriviaQuizL10nEn();
  }

  throw FlutterError(
    'TriviaQuizL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
