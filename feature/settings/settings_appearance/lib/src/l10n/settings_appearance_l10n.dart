import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'settings_appearance_l10n_de.dart';
import 'settings_appearance_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SettingsAppearanceL10n
/// returned by `SettingsAppearanceL10n.of(context)`.
///
/// Applications need to include `SettingsAppearanceL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/settings_appearance_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SettingsAppearanceL10n.localizationsDelegates,
///   supportedLocales: SettingsAppearanceL10n.supportedLocales,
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
/// be consistent with the languages listed in the SettingsAppearanceL10n.supportedLocales
/// property.
abstract class SettingsAppearanceL10n {
  SettingsAppearanceL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SettingsAppearanceL10n of(BuildContext context) {
    return Localizations.of<SettingsAppearanceL10n>(context, SettingsAppearanceL10n)!;
  }

  static const LocalizationsDelegate<SettingsAppearanceL10n> delegate = _SettingsAppearanceL10nDelegate();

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

  /// The appearance settings page title.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearanceTitle;

  /// Header of the theme mode choice.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsAppearanceThemeHeader;

  /// Theme mode: follow the device.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsAppearanceThemeSystem;

  /// Theme mode: always light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsAppearanceThemeLight;

  /// Theme mode: always dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsAppearanceThemeDark;

  /// Header of the density choice.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get settingsAppearanceDensityHeader;

  /// Density: the default spacing.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get settingsAppearanceDensityComfortable;

  /// Density: tighter spacing.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get settingsAppearanceDensityCompact;

  /// The reduce motion switch.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsAppearanceReduceMotion;

  /// Below the reduce motion switch.
  ///
  /// In en, this message translates to:
  /// **'Turns off the app\'s own animations.'**
  String get settingsAppearanceReduceMotionHint;

  /// Sync status when signed out.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device.'**
  String get settingsAppearanceSyncLocal;

  /// Sync status while a sync is on its way.
  ///
  /// In en, this message translates to:
  /// **'Syncing with your account…'**
  String get settingsAppearanceSyncPending;

  /// Sync status when the account holds what is shown.
  ///
  /// In en, this message translates to:
  /// **'Synced with your account.'**
  String get settingsAppearanceSyncSynced;

  /// Sync status after a failed sync.
  ///
  /// In en, this message translates to:
  /// **'Not synced. Your choice is kept on this device.'**
  String get settingsAppearanceSyncOffline;

  /// Sync status after a conflict was resolved.
  ///
  /// In en, this message translates to:
  /// **'Synced. A change from another device was kept too.'**
  String get settingsAppearanceSyncConflictResolved;

  /// Signed out: the button that asks to sign in.
  ///
  /// In en, this message translates to:
  /// **'Sync across devices'**
  String get settingsAppearanceSyncAcrossDevices;

  /// While the app signs the user in.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you to sign in.'**
  String get settingsAppearanceSigningIn;

  /// Opens the explainer, and its title.
  ///
  /// In en, this message translates to:
  /// **'About themes'**
  String get settingsAppearanceAbout;

  /// Explainer: the system theme.
  ///
  /// In en, this message translates to:
  /// **'System follows your device: the app is dark when your device is.'**
  String get settingsAppearanceAboutSystem;

  /// Explainer: light and dark.
  ///
  /// In en, this message translates to:
  /// **'Light and Dark keep the app in one look, whatever your device does.'**
  String get settingsAppearanceAboutLightDark;

  /// Explainer: density.
  ///
  /// In en, this message translates to:
  /// **'Compact fits more on the screen by tightening the spacing.'**
  String get settingsAppearanceAboutDensity;

  /// Explainer: reduce motion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion turns off the app\'s own animations, such as charts drawing in. Your device\'s setting still applies.'**
  String get settingsAppearanceAboutReduceMotion;

  /// Explainer: sync.
  ///
  /// In en, this message translates to:
  /// **'Signed in, your choice follows you to every device. Signed out, it stays on this one.'**
  String get settingsAppearanceAboutSync;

  /// The reset button.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get settingsAppearanceReset;

  /// Title of the reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'Reset the appearance?'**
  String get settingsAppearanceResetTitle;

  /// Body of the reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'The app goes back to System, Comfortable and Reduce motion off.'**
  String get settingsAppearanceResetMessage;

  /// Confirm button of the reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get settingsAppearanceResetConfirm;

  /// Title when the device could not save.
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get settingsAppearanceSaveFailedTitle;

  /// Message when the device could not save.
  ///
  /// In en, this message translates to:
  /// **'Your choice applies now, but this device could not save it.'**
  String get settingsAppearanceSaveFailed;
}

class _SettingsAppearanceL10nDelegate extends LocalizationsDelegate<SettingsAppearanceL10n> {
  const _SettingsAppearanceL10nDelegate();

  @override
  Future<SettingsAppearanceL10n> load(Locale locale) {
    return SynchronousFuture<SettingsAppearanceL10n>(lookupSettingsAppearanceL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SettingsAppearanceL10nDelegate old) => false;
}

SettingsAppearanceL10n lookupSettingsAppearanceL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return SettingsAppearanceL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return SettingsAppearanceL10nDe();
    case 'en': return SettingsAppearanceL10nEn();
  }

  throw FlutterError(
    'SettingsAppearanceL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
