import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'store_checkout_l10n_de.dart';
import 'store_checkout_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoreCheckoutL10n
/// returned by `StoreCheckoutL10n.of(context)`.
///
/// Applications need to include `StoreCheckoutL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/store_checkout_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoreCheckoutL10n.localizationsDelegates,
///   supportedLocales: StoreCheckoutL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoreCheckoutL10n.supportedLocales
/// property.
abstract class StoreCheckoutL10n {
  StoreCheckoutL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoreCheckoutL10n of(BuildContext context) {
    return Localizations.of<StoreCheckoutL10n>(context, StoreCheckoutL10n)!;
  }

  static const LocalizationsDelegate<StoreCheckoutL10n> delegate = _StoreCheckoutL10nDelegate();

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
  /// **'Checkout'**
  String get storeCheckoutTitle;

  /// The step indicator.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String storeCheckoutStep(int step, int total);

  /// The Back button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get storeCheckoutBack;

  /// The Next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get storeCheckoutNext;

  /// The submit button.
  ///
  /// In en, this message translates to:
  /// **'Send purchase'**
  String get storeCheckoutCreate;

  /// Why the submit button is off.
  ///
  /// In en, this message translates to:
  /// **'Fill in the form to continue.'**
  String get storeCheckoutBlockedHint;

  /// Title when the session ended while the form was open.
  ///
  /// In en, this message translates to:
  /// **'You are no longer signed in as before'**
  String get storeCheckoutSessionEndedTitle;

  /// Message below the session-ended title.
  ///
  /// In en, this message translates to:
  /// **'The account changed, so nothing more was saved.'**
  String get storeCheckoutSessionEndedMessage;

  /// Screen-reader label while the save runs.
  ///
  /// In en, this message translates to:
  /// **'Saving the purchase'**
  String get storeCheckoutSaving;

  /// Label of the order reference field.
  ///
  /// In en, this message translates to:
  /// **'Order reference'**
  String get storeCheckoutReferenceLabel;

  /// Error under an empty order reference.
  ///
  /// In en, this message translates to:
  /// **'Enter a order reference.'**
  String get storeCheckoutReferenceRequired;

  /// Error under a order reference that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String storeCheckoutReferenceTooLong(int max);

  /// Error under a order reference the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This order reference was not accepted.'**
  String get storeCheckoutReferenceRefused;

  /// Label of the note for the store field.
  ///
  /// In en, this message translates to:
  /// **'Note for the store'**
  String get storeCheckoutNoteLabel;

  /// Error under an empty note for the store.
  ///
  /// In en, this message translates to:
  /// **'Enter a note for the store.'**
  String get storeCheckoutNoteRequired;

  /// Error under a note for the store that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String storeCheckoutNoteTooLong(int max);

  /// Error under a note for the store the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This note for the store was not accepted.'**
  String get storeCheckoutNoteRefused;
}

class _StoreCheckoutL10nDelegate extends LocalizationsDelegate<StoreCheckoutL10n> {
  const _StoreCheckoutL10nDelegate();

  @override
  Future<StoreCheckoutL10n> load(Locale locale) {
    return SynchronousFuture<StoreCheckoutL10n>(lookupStoreCheckoutL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoreCheckoutL10nDelegate old) => false;
}

StoreCheckoutL10n lookupStoreCheckoutL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoreCheckoutL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoreCheckoutL10nDe();
    case 'en': return StoreCheckoutL10nEn();
  }

  throw FlutterError(
    'StoreCheckoutL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
