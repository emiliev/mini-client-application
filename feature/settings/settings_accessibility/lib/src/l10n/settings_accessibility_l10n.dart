import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'settings_accessibility_l10n_de.dart';
import 'settings_accessibility_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SettingsAccessibilityL10n
/// returned by `SettingsAccessibilityL10n.of(context)`.
///
/// Applications need to include `SettingsAccessibilityL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/settings_accessibility_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SettingsAccessibilityL10n.localizationsDelegates,
///   supportedLocales: SettingsAccessibilityL10n.supportedLocales,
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
/// be consistent with the languages listed in the SettingsAccessibilityL10n.supportedLocales
/// property.
abstract class SettingsAccessibilityL10n {
  SettingsAccessibilityL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SettingsAccessibilityL10n of(BuildContext context) {
    return Localizations.of<SettingsAccessibilityL10n>(context, SettingsAccessibilityL10n)!;
  }

  static const LocalizationsDelegate<SettingsAccessibilityL10n> delegate = _SettingsAccessibilityL10nDelegate();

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

  /// The page title.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get settingsAccessibilityTitle;

  /// Header of the density choice.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get settingsAccessibilityDensityHeader;

  /// Density - comfortable.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get settingsAccessibilityDensityComfortable;

  /// Density - compact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get settingsAccessibilityDensityCompact;

  /// Header of the reduce motion choice.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get settingsAccessibilityReduceMotionHeader;

  /// The reduce motion switch.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get settingsAccessibilityReduceMotion;
}

class _SettingsAccessibilityL10nDelegate extends LocalizationsDelegate<SettingsAccessibilityL10n> {
  const _SettingsAccessibilityL10nDelegate();

  @override
  Future<SettingsAccessibilityL10n> load(Locale locale) {
    return SynchronousFuture<SettingsAccessibilityL10n>(lookupSettingsAccessibilityL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SettingsAccessibilityL10nDelegate old) => false;
}

SettingsAccessibilityL10n lookupSettingsAccessibilityL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return SettingsAccessibilityL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return SettingsAccessibilityL10nDe();
    case 'en': return SettingsAccessibilityL10nEn();
  }

  throw FlutterError(
    'SettingsAccessibilityL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
