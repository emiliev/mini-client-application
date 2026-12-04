import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'help_contact_l10n_de.dart';
import 'help_contact_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of HelpContactL10n
/// returned by `HelpContactL10n.of(context)`.
///
/// Applications need to include `HelpContactL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/help_contact_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: HelpContactL10n.localizationsDelegates,
///   supportedLocales: HelpContactL10n.supportedLocales,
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
/// be consistent with the languages listed in the HelpContactL10n.supportedLocales
/// property.
abstract class HelpContactL10n {
  HelpContactL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static HelpContactL10n of(BuildContext context) {
    return Localizations.of<HelpContactL10n>(context, HelpContactL10n)!;
  }

  static const LocalizationsDelegate<HelpContactL10n> delegate = _HelpContactL10nDelegate();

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
  /// **'Contact support'**
  String get helpContactTitle;

  /// The step indicator.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String helpContactStep(int step, int total);

  /// The Back button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get helpContactBack;

  /// The Next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get helpContactNext;

  /// The submit button.
  ///
  /// In en, this message translates to:
  /// **'Send ticket'**
  String get helpContactCreate;

  /// Why the submit button is off.
  ///
  /// In en, this message translates to:
  /// **'Fill in the form to continue.'**
  String get helpContactBlockedHint;

  /// Title when the session ended while the form was open.
  ///
  /// In en, this message translates to:
  /// **'You are no longer signed in as before'**
  String get helpContactSessionEndedTitle;

  /// Message below the session-ended title.
  ///
  /// In en, this message translates to:
  /// **'The account changed, so nothing more was saved.'**
  String get helpContactSessionEndedMessage;

  /// Screen-reader label while the save runs.
  ///
  /// In en, this message translates to:
  /// **'Saving the ticket'**
  String get helpContactSaving;

  /// Label of the subject field.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get helpContactSubjectLabel;

  /// Error under an empty subject.
  ///
  /// In en, this message translates to:
  /// **'Enter a subject.'**
  String get helpContactSubjectRequired;

  /// Error under a subject that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String helpContactSubjectTooLong(int max);

  /// Error under a subject the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This subject was not accepted.'**
  String get helpContactSubjectRefused;

  /// Label of the message field.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get helpContactMessageLabel;

  /// Error under an empty message.
  ///
  /// In en, this message translates to:
  /// **'Enter a message.'**
  String get helpContactMessageRequired;

  /// Error under a message that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String helpContactMessageTooLong(int max);

  /// Error under a message the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This message was not accepted.'**
  String get helpContactMessageRefused;
}

class _HelpContactL10nDelegate extends LocalizationsDelegate<HelpContactL10n> {
  const _HelpContactL10nDelegate();

  @override
  Future<HelpContactL10n> load(Locale locale) {
    return SynchronousFuture<HelpContactL10n>(lookupHelpContactL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_HelpContactL10nDelegate old) => false;
}

HelpContactL10n lookupHelpContactL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return HelpContactL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return HelpContactL10nDe();
    case 'en': return HelpContactL10nEn();
  }

  throw FlutterError(
    'HelpContactL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
