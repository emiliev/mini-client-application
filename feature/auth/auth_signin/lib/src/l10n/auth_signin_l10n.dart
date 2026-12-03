import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'auth_signin_l10n_de.dart';
import 'auth_signin_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AuthSignInL10n
/// returned by `AuthSignInL10n.of(context)`.
///
/// Applications need to include `AuthSignInL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/auth_signin_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AuthSignInL10n.localizationsDelegates,
///   supportedLocales: AuthSignInL10n.supportedLocales,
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
/// be consistent with the languages listed in the AuthSignInL10n.supportedLocales
/// property.
abstract class AuthSignInL10n {
  AuthSignInL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AuthSignInL10n of(BuildContext context) {
    return Localizations.of<AuthSignInL10n>(context, AuthSignInL10n)!;
  }

  static const LocalizationsDelegate<AuthSignInL10n> delegate = _AuthSignInL10nDelegate();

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

  /// App bar title of the sign-in form.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignInTitle;

  /// Line above the form when nothing says what the sign-in is for.
  ///
  /// In en, this message translates to:
  /// **'Use your Mini Client account.'**
  String get authSignInIntro;

  /// Line above the form when the user wants to favourite something.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your favourites.'**
  String get authSignInReasonFavourites;

  /// Line above the form when the user opens the reading lists.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your reading lists.'**
  String get authSignInReasonReadingLists;

  /// Line above the form when the user wants to use the cart.
  ///
  /// In en, this message translates to:
  /// **'Sign in to use your cart.'**
  String get authSignInReasonCart;

  /// Line above the form when the user wants to save a trivia score.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your trivia results.'**
  String get authSignInReasonTriviaResults;

  /// Line above the form when the user wants to sync the appearance settings.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your appearance across devices.'**
  String get authSignInReasonAppearanceSync;

  /// Label of the email field.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authSignInEmailLabel;

  /// Label of the password field.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authSignInPasswordLabel;

  /// Error under the email field when it is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address.'**
  String get authSignInEmailRequired;

  /// Error under the email field when it is not shaped like an address.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get authSignInEmailInvalid;

  /// Error under the password field when it is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get authSignInPasswordRequired;

  /// The submit button.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignInSubmit;

  /// The submit button's label while the request runs.
  ///
  /// In en, this message translates to:
  /// **'Signing in'**
  String get authSignInBusy;

  /// The submit button's label after a failure that may pass.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get authSignInTryAgain;

  /// Leaves the form without signing in.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get authSignInNotNow;

  /// Form error when the backend refused the credentials.
  ///
  /// In en, this message translates to:
  /// **'The email or password is wrong.'**
  String get authSignInInvalidCredentials;

  /// Form error when the request failed; the reason is the app's shared error text.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in. {reason}'**
  String authSignInFailed(String reason);

  /// Heading of the list of accounts that fill in the form.
  ///
  /// In en, this message translates to:
  /// **'Use a demo account'**
  String get authSignInDemoTitle;

  /// Line under the demo accounts' heading.
  ///
  /// In en, this message translates to:
  /// **'Fills in the form with a test account.'**
  String get authSignInDemoHint;

  /// The button that fills in the form with one demo account.
  ///
  /// In en, this message translates to:
  /// **'{name} ({email})'**
  String authSignInDemoAccount(String name, String email);
}

class _AuthSignInL10nDelegate extends LocalizationsDelegate<AuthSignInL10n> {
  const _AuthSignInL10nDelegate();

  @override
  Future<AuthSignInL10n> load(Locale locale) {
    return SynchronousFuture<AuthSignInL10n>(lookupAuthSignInL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AuthSignInL10nDelegate old) => false;
}

AuthSignInL10n lookupAuthSignInL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return AuthSignInL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return AuthSignInL10nDe();
    case 'en': return AuthSignInL10nEn();
  }

  throw FlutterError(
    'AuthSignInL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
