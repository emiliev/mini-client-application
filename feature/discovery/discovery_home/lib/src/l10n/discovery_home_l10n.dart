import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'discovery_home_l10n_de.dart';
import 'discovery_home_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DiscoveryHomeL10n
/// returned by `DiscoveryHomeL10n.of(context)`.
///
/// Applications need to include `DiscoveryHomeL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/discovery_home_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DiscoveryHomeL10n.localizationsDelegates,
///   supportedLocales: DiscoveryHomeL10n.supportedLocales,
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
/// be consistent with the languages listed in the DiscoveryHomeL10n.supportedLocales
/// property.
abstract class DiscoveryHomeL10n {
  DiscoveryHomeL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DiscoveryHomeL10n of(BuildContext context) {
    return Localizations.of<DiscoveryHomeL10n>(context, DiscoveryHomeL10n)!;
  }

  static const LocalizationsDelegate<DiscoveryHomeL10n> delegate = _DiscoveryHomeL10nDelegate();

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
  /// **'Discover'**
  String get discoveryHomeTitle;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String discoveryHomeSectionLoading(String section);

  /// Header of the crossover events section.
  ///
  /// In en, this message translates to:
  /// **'Crossover events'**
  String get discoveryHomeEvents;

  /// The crossover events section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The events could not be loaded.'**
  String get discoveryHomeEventsError;

  /// The crossover events section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No events right now.'**
  String get discoveryHomeEventsEmpty;

  /// Header of the new issues section.
  ///
  /// In en, this message translates to:
  /// **'New issues'**
  String get discoveryHomeIssues;

  /// The new issues section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The issues could not be loaded.'**
  String get discoveryHomeIssuesError;

  /// The new issues section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No issues right now.'**
  String get discoveryHomeIssuesEmpty;

  /// Header of the latest news section.
  ///
  /// In en, this message translates to:
  /// **'Latest news'**
  String get discoveryHomeNews;

  /// The latest news section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The articles could not be loaded.'**
  String get discoveryHomeNewsError;

  /// The latest news section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No articles right now.'**
  String get discoveryHomeNewsEmpty;
}

class _DiscoveryHomeL10nDelegate extends LocalizationsDelegate<DiscoveryHomeL10n> {
  const _DiscoveryHomeL10nDelegate();

  @override
  Future<DiscoveryHomeL10n> load(Locale locale) {
    return SynchronousFuture<DiscoveryHomeL10n>(lookupDiscoveryHomeL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DiscoveryHomeL10nDelegate old) => false;
}

DiscoveryHomeL10n lookupDiscoveryHomeL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return DiscoveryHomeL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return DiscoveryHomeL10nDe();
    case 'en': return DiscoveryHomeL10nEn();
  }

  throw FlutterError(
    'DiscoveryHomeL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
