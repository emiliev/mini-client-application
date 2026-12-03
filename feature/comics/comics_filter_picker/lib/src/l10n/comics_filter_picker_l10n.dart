import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'comics_filter_picker_l10n_de.dart';
import 'comics_filter_picker_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ComicsFilterPickerL10n
/// returned by `ComicsFilterPickerL10n.of(context)`.
///
/// Applications need to include `ComicsFilterPickerL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/comics_filter_picker_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ComicsFilterPickerL10n.localizationsDelegates,
///   supportedLocales: ComicsFilterPickerL10n.supportedLocales,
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
/// be consistent with the languages listed in the ComicsFilterPickerL10n.supportedLocales
/// property.
abstract class ComicsFilterPickerL10n {
  ComicsFilterPickerL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ComicsFilterPickerL10n of(BuildContext context) {
    return Localizations.of<ComicsFilterPickerL10n>(context, ComicsFilterPickerL10n)!;
  }

  static const LocalizationsDelegate<ComicsFilterPickerL10n> delegate = _ComicsFilterPickerL10nDelegate();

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
  /// **'Filter comics'**
  String get comicsFilterPickerTitle;

  /// The step indicator.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String comicsFilterPickerStep(int step, int total);

  /// The Back button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get comicsFilterPickerBack;

  /// The Next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get comicsFilterPickerNext;

  /// The submit button.
  ///
  /// In en, this message translates to:
  /// **'Send filter'**
  String get comicsFilterPickerCreate;

  /// Why the submit button is off.
  ///
  /// In en, this message translates to:
  /// **'Fill in the form to continue.'**
  String get comicsFilterPickerBlockedHint;

  /// Title when the session ended while the form was open.
  ///
  /// In en, this message translates to:
  /// **'You are no longer signed in as before'**
  String get comicsFilterPickerSessionEndedTitle;

  /// Message below the session-ended title.
  ///
  /// In en, this message translates to:
  /// **'The account changed, so nothing more was saved.'**
  String get comicsFilterPickerSessionEndedMessage;

  /// Screen-reader label while the save runs.
  ///
  /// In en, this message translates to:
  /// **'Saving the filter'**
  String get comicsFilterPickerSaving;

  /// Label of the filter name field.
  ///
  /// In en, this message translates to:
  /// **'Filter name'**
  String get comicsFilterPickerNameLabel;

  /// Error under an empty filter name.
  ///
  /// In en, this message translates to:
  /// **'Enter a filter name.'**
  String get comicsFilterPickerNameRequired;

  /// Error under a filter name that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String comicsFilterPickerNameTooLong(int max);

  /// Error under a filter name the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This filter name was not accepted.'**
  String get comicsFilterPickerNameRefused;

  /// Label of the format field.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get comicsFilterPickerFormatLabel;

  /// Error under an empty format.
  ///
  /// In en, this message translates to:
  /// **'Enter a format.'**
  String get comicsFilterPickerFormatRequired;

  /// Error under a format that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String comicsFilterPickerFormatTooLong(int max);

  /// Error under a format the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This format was not accepted.'**
  String get comicsFilterPickerFormatRefused;
}

class _ComicsFilterPickerL10nDelegate extends LocalizationsDelegate<ComicsFilterPickerL10n> {
  const _ComicsFilterPickerL10nDelegate();

  @override
  Future<ComicsFilterPickerL10n> load(Locale locale) {
    return SynchronousFuture<ComicsFilterPickerL10n>(lookupComicsFilterPickerL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ComicsFilterPickerL10nDelegate old) => false;
}

ComicsFilterPickerL10n lookupComicsFilterPickerL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ComicsFilterPickerL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ComicsFilterPickerL10nDe();
    case 'en': return ComicsFilterPickerL10nEn();
  }

  throw FlutterError(
    'ComicsFilterPickerL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
