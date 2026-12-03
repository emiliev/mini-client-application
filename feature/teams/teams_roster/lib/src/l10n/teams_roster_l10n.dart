import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'teams_roster_l10n_de.dart';
import 'teams_roster_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of TeamsRosterL10n
/// returned by `TeamsRosterL10n.of(context)`.
///
/// Applications need to include `TeamsRosterL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/teams_roster_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: TeamsRosterL10n.localizationsDelegates,
///   supportedLocales: TeamsRosterL10n.supportedLocales,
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
/// be consistent with the languages listed in the TeamsRosterL10n.supportedLocales
/// property.
abstract class TeamsRosterL10n {
  TeamsRosterL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static TeamsRosterL10n of(BuildContext context) {
    return Localizations.of<TeamsRosterL10n>(context, TeamsRosterL10n)!;
  }

  static const LocalizationsDelegate<TeamsRosterL10n> delegate = _TeamsRosterL10nDelegate();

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

  /// Title of the team page before the team has loaded.
  ///
  /// In en, this message translates to:
  /// **'Roster'**
  String get teamsRosterTitle;

  /// Screen-reader label while the team loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the team'**
  String get teamsRosterLoading;

  /// Title when the team fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The team could not be loaded'**
  String get teamsRosterErrorTitle;

  /// Title when no team has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Team not found'**
  String get teamsRosterNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This team does not exist.'**
  String get teamsRosterNotFoundMessage;

  /// Favourite toggle while the team is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get teamsRosterFavouriteAdd;

  /// Favourite toggle while the team is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get teamsRosterFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get teamsRosterFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get teamsRosterFavouriteLoadFailed;
}

class _TeamsRosterL10nDelegate extends LocalizationsDelegate<TeamsRosterL10n> {
  const _TeamsRosterL10nDelegate();

  @override
  Future<TeamsRosterL10n> load(Locale locale) {
    return SynchronousFuture<TeamsRosterL10n>(lookupTeamsRosterL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_TeamsRosterL10nDelegate old) => false;
}

TeamsRosterL10n lookupTeamsRosterL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return TeamsRosterL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return TeamsRosterL10nDe();
    case 'en': return TeamsRosterL10nEn();
  }

  throw FlutterError(
    'TeamsRosterL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
