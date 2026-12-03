import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'developer_feature_flags_l10n_de.dart';
import 'developer_feature_flags_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DeveloperFeatureFlagsL10n
/// returned by `DeveloperFeatureFlagsL10n.of(context)`.
///
/// Applications need to include `DeveloperFeatureFlagsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/developer_feature_flags_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DeveloperFeatureFlagsL10n.localizationsDelegates,
///   supportedLocales: DeveloperFeatureFlagsL10n.supportedLocales,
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
/// be consistent with the languages listed in the DeveloperFeatureFlagsL10n.supportedLocales
/// property.
abstract class DeveloperFeatureFlagsL10n {
  DeveloperFeatureFlagsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DeveloperFeatureFlagsL10n of(BuildContext context) {
    return Localizations.of<DeveloperFeatureFlagsL10n>(context, DeveloperFeatureFlagsL10n)!;
  }

  static const LocalizationsDelegate<DeveloperFeatureFlagsL10n> delegate = _DeveloperFeatureFlagsL10nDelegate();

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
  /// **'Feature flags'**
  String get developerFeatureFlagsTitle;

  /// The remote flags row.
  ///
  /// In en, this message translates to:
  /// **'Remote flags'**
  String get developerFeatureFlagsRowRemote;

  /// The local overrides row.
  ///
  /// In en, this message translates to:
  /// **'Local overrides'**
  String get developerFeatureFlagsRowOverrides;
}

class _DeveloperFeatureFlagsL10nDelegate extends LocalizationsDelegate<DeveloperFeatureFlagsL10n> {
  const _DeveloperFeatureFlagsL10nDelegate();

  @override
  Future<DeveloperFeatureFlagsL10n> load(Locale locale) {
    return SynchronousFuture<DeveloperFeatureFlagsL10n>(lookupDeveloperFeatureFlagsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DeveloperFeatureFlagsL10nDelegate old) => false;
}

DeveloperFeatureFlagsL10n lookupDeveloperFeatureFlagsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return DeveloperFeatureFlagsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return DeveloperFeatureFlagsL10nDe();
    case 'en': return DeveloperFeatureFlagsL10nEn();
  }

  throw FlutterError(
    'DeveloperFeatureFlagsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
