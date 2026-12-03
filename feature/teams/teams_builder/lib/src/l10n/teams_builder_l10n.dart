import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'teams_builder_l10n_de.dart';
import 'teams_builder_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of TeamsBuilderL10n
/// returned by `TeamsBuilderL10n.of(context)`.
///
/// Applications need to include `TeamsBuilderL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/teams_builder_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: TeamsBuilderL10n.localizationsDelegates,
///   supportedLocales: TeamsBuilderL10n.supportedLocales,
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
/// be consistent with the languages listed in the TeamsBuilderL10n.supportedLocales
/// property.
abstract class TeamsBuilderL10n {
  TeamsBuilderL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static TeamsBuilderL10n of(BuildContext context) {
    return Localizations.of<TeamsBuilderL10n>(context, TeamsBuilderL10n)!;
  }

  static const LocalizationsDelegate<TeamsBuilderL10n> delegate = _TeamsBuilderL10nDelegate();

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

  /// App bar title of the form.
  ///
  /// In en, this message translates to:
  /// **'Build a team'**
  String get teamsBuilderTitle;

  /// The step indicator.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String teamsBuilderStep(int step, int total);

  /// The Back button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get teamsBuilderBack;

  /// The Next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get teamsBuilderNext;

  /// The submit button.
  ///
  /// In en, this message translates to:
  /// **'Send team'**
  String get teamsBuilderCreate;

  /// Why the submit button is off.
  ///
  /// In en, this message translates to:
  /// **'Fill in the form to continue.'**
  String get teamsBuilderBlockedHint;

  /// Title when the session ended while the form was open.
  ///
  /// In en, this message translates to:
  /// **'You are no longer signed in as before'**
  String get teamsBuilderSessionEndedTitle;

  /// Message below the session-ended title.
  ///
  /// In en, this message translates to:
  /// **'The account changed, so nothing more was saved.'**
  String get teamsBuilderSessionEndedMessage;

  /// Screen-reader label while the save runs.
  ///
  /// In en, this message translates to:
  /// **'Saving the team'**
  String get teamsBuilderSaving;

  /// Label of the team name field.
  ///
  /// In en, this message translates to:
  /// **'Team name'**
  String get teamsBuilderNameLabel;

  /// Error under an empty team name.
  ///
  /// In en, this message translates to:
  /// **'Enter a team name.'**
  String get teamsBuilderNameRequired;

  /// Error under a team name that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String teamsBuilderNameTooLong(int max);

  /// Error under a team name the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This team name was not accepted.'**
  String get teamsBuilderNameRefused;

  /// Label of the motto field.
  ///
  /// In en, this message translates to:
  /// **'Motto'**
  String get teamsBuilderMottoLabel;

  /// Error under an empty motto.
  ///
  /// In en, this message translates to:
  /// **'Enter a motto.'**
  String get teamsBuilderMottoRequired;

  /// Error under a motto that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String teamsBuilderMottoTooLong(int max);

  /// Error under a motto the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This motto was not accepted.'**
  String get teamsBuilderMottoRefused;
}

class _TeamsBuilderL10nDelegate extends LocalizationsDelegate<TeamsBuilderL10n> {
  const _TeamsBuilderL10nDelegate();

  @override
  Future<TeamsBuilderL10n> load(Locale locale) {
    return SynchronousFuture<TeamsBuilderL10n>(lookupTeamsBuilderL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_TeamsBuilderL10nDelegate old) => false;
}

TeamsBuilderL10n lookupTeamsBuilderL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return TeamsBuilderL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return TeamsBuilderL10nDe();
    case 'en': return TeamsBuilderL10nEn();
  }

  throw FlutterError(
    'TeamsBuilderL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
