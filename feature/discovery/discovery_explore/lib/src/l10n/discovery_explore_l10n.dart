import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'discovery_explore_l10n_de.dart';
import 'discovery_explore_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DiscoveryExploreL10n
/// returned by `DiscoveryExploreL10n.of(context)`.
///
/// Applications need to include `DiscoveryExploreL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/discovery_explore_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DiscoveryExploreL10n.localizationsDelegates,
///   supportedLocales: DiscoveryExploreL10n.supportedLocales,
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
/// be consistent with the languages listed in the DiscoveryExploreL10n.supportedLocales
/// property.
abstract class DiscoveryExploreL10n {
  DiscoveryExploreL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DiscoveryExploreL10n of(BuildContext context) {
    return Localizations.of<DiscoveryExploreL10n>(context, DiscoveryExploreL10n)!;
  }

  static const LocalizationsDelegate<DiscoveryExploreL10n> delegate = _DiscoveryExploreL10nDelegate();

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
  /// **'Explore'**
  String get discoveryExploreTitle;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String discoveryExploreSectionLoading(String section);

  /// Header of the teams section.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get discoveryExploreTeams;

  /// The teams section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The teams could not be loaded.'**
  String get discoveryExploreTeamsError;

  /// The teams section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No teams right now.'**
  String get discoveryExploreTeamsEmpty;

  /// Header of the locations section.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get discoveryExploreLocations;

  /// The locations section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The locations could not be loaded.'**
  String get discoveryExploreLocationsError;

  /// The locations section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No locations right now.'**
  String get discoveryExploreLocationsEmpty;

  /// Header of the creators section.
  ///
  /// In en, this message translates to:
  /// **'Creators'**
  String get discoveryExploreCreators;

  /// The creators section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The creators could not be loaded.'**
  String get discoveryExploreCreatorsError;

  /// The creators section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No creators right now.'**
  String get discoveryExploreCreatorsEmpty;
}

class _DiscoveryExploreL10nDelegate extends LocalizationsDelegate<DiscoveryExploreL10n> {
  const _DiscoveryExploreL10nDelegate();

  @override
  Future<DiscoveryExploreL10n> load(Locale locale) {
    return SynchronousFuture<DiscoveryExploreL10n>(lookupDiscoveryExploreL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DiscoveryExploreL10nDelegate old) => false;
}

DiscoveryExploreL10n lookupDiscoveryExploreL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return DiscoveryExploreL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return DiscoveryExploreL10nDe();
    case 'en': return DiscoveryExploreL10nEn();
  }

  throw FlutterError(
    'DiscoveryExploreL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
