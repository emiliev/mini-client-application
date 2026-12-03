import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'settings_home_l10n_de.dart';
import 'settings_home_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SettingsHomeL10n
/// returned by `SettingsHomeL10n.of(context)`.
///
/// Applications need to include `SettingsHomeL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/settings_home_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SettingsHomeL10n.localizationsDelegates,
///   supportedLocales: SettingsHomeL10n.supportedLocales,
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
/// be consistent with the languages listed in the SettingsHomeL10n.supportedLocales
/// property.
abstract class SettingsHomeL10n {
  SettingsHomeL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SettingsHomeL10n of(BuildContext context) {
    return Localizations.of<SettingsHomeL10n>(context, SettingsHomeL10n)!;
  }

  static const LocalizationsDelegate<SettingsHomeL10n> delegate = _SettingsHomeL10nDelegate();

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

  /// The settings index page title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsHomeTitle;

  /// Header of the account section.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsHomeAccountHeader;

  /// Account row title while nobody is signed in.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get settingsHomeNotSignedIn;

  /// Account row title while someone is signed in; the name is their display name (their id until it is known).
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String settingsHomeSignedInAs(String name);

  /// The button that opens the app's sign-in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get settingsHomeSignIn;

  /// The button that ends the session.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get settingsHomeSignOut;

  /// The Appearance row; it opens the appearance settings.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsHomeAppearance;

  /// Theme mode shown under the Appearance row: follow the device.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsHomeThemeSystem;

  /// Theme mode shown under the Appearance row: always light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsHomeThemeLight;

  /// Theme mode shown under the Appearance row: always dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsHomeThemeDark;

  /// Header of the about section.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsHomeAboutHeader;

  /// Label of the app's version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsHomeAboutVersion;

  /// The app's version with its build number.
  ///
  /// In en, this message translates to:
  /// **'{version} (build {build})'**
  String settingsHomeAboutVersionValue(String version, String build);

  /// Label of the build number, when the app has no version.
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get settingsHomeAboutBuild;

  /// Label of the seed of the mocked backend (the app has no other backend).
  ///
  /// In en, this message translates to:
  /// **'Mocked backend seed'**
  String get settingsHomeAboutSeed;
}

class _SettingsHomeL10nDelegate extends LocalizationsDelegate<SettingsHomeL10n> {
  const _SettingsHomeL10nDelegate();

  @override
  Future<SettingsHomeL10n> load(Locale locale) {
    return SynchronousFuture<SettingsHomeL10n>(lookupSettingsHomeL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SettingsHomeL10nDelegate old) => false;
}

SettingsHomeL10n lookupSettingsHomeL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return SettingsHomeL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return SettingsHomeL10nDe();
    case 'en': return SettingsHomeL10nEn();
  }

  throw FlutterError(
    'SettingsHomeL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
