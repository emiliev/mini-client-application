import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'profile_overview_l10n_de.dart';
import 'profile_overview_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ProfileOverviewL10n
/// returned by `ProfileOverviewL10n.of(context)`.
///
/// Applications need to include `ProfileOverviewL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/profile_overview_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ProfileOverviewL10n.localizationsDelegates,
///   supportedLocales: ProfileOverviewL10n.supportedLocales,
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
/// be consistent with the languages listed in the ProfileOverviewL10n.supportedLocales
/// property.
abstract class ProfileOverviewL10n {
  ProfileOverviewL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ProfileOverviewL10n of(BuildContext context) {
    return Localizations.of<ProfileOverviewL10n>(context, ProfileOverviewL10n)!;
  }

  static const LocalizationsDelegate<ProfileOverviewL10n> delegate = _ProfileOverviewL10nDelegate();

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
  /// **'My profile'**
  String get profileOverviewTitle;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String profileOverviewSectionLoading(String section);

  /// Header of the favourite teams section.
  ///
  /// In en, this message translates to:
  /// **'Favourite teams'**
  String get profileOverviewTeams;

  /// The favourite teams section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The teams could not be loaded.'**
  String get profileOverviewTeamsError;

  /// The favourite teams section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No teams right now.'**
  String get profileOverviewTeamsEmpty;

  /// Header of the places visited section.
  ///
  /// In en, this message translates to:
  /// **'Places visited'**
  String get profileOverviewPlaces;

  /// The places visited section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The locations could not be loaded.'**
  String get profileOverviewPlacesError;

  /// The places visited section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No locations right now.'**
  String get profileOverviewPlacesEmpty;

  /// Header of the creators i follow section.
  ///
  /// In en, this message translates to:
  /// **'Creators I follow'**
  String get profileOverviewCreators;

  /// The creators i follow section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The creators could not be loaded.'**
  String get profileOverviewCreatorsError;

  /// The creators i follow section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No creators right now.'**
  String get profileOverviewCreatorsEmpty;
}

class _ProfileOverviewL10nDelegate extends LocalizationsDelegate<ProfileOverviewL10n> {
  const _ProfileOverviewL10nDelegate();

  @override
  Future<ProfileOverviewL10n> load(Locale locale) {
    return SynchronousFuture<ProfileOverviewL10n>(lookupProfileOverviewL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ProfileOverviewL10nDelegate old) => false;
}

ProfileOverviewL10n lookupProfileOverviewL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ProfileOverviewL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ProfileOverviewL10nDe();
    case 'en': return ProfileOverviewL10nEn();
  }

  throw FlutterError(
    'ProfileOverviewL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
