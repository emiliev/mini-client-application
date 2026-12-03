import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'characters_details_l10n_de.dart';
import 'characters_details_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CharacterDetailsL10n
/// returned by `CharacterDetailsL10n.of(context)`.
///
/// Applications need to include `CharacterDetailsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/characters_details_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CharacterDetailsL10n.localizationsDelegates,
///   supportedLocales: CharacterDetailsL10n.supportedLocales,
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
/// be consistent with the languages listed in the CharacterDetailsL10n.supportedLocales
/// property.
abstract class CharacterDetailsL10n {
  CharacterDetailsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CharacterDetailsL10n of(BuildContext context) {
    return Localizations.of<CharacterDetailsL10n>(context, CharacterDetailsL10n)!;
  }

  static const LocalizationsDelegate<CharacterDetailsL10n> delegate = _CharacterDetailsL10nDelegate();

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

  /// Title of the profile page before the character has loaded.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get characterDetailsTitle;

  /// Screen-reader label while the character loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the character'**
  String get characterDetailsLoading;

  /// Title when the character fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The character could not be loaded'**
  String get characterDetailsErrorTitle;

  /// Title when no character has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Character not found'**
  String get characterDetailsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This character does not exist or is no longer available.'**
  String get characterDetailsNotFoundMessage;

  /// Screen-reader label of the portrait image.
  ///
  /// In en, this message translates to:
  /// **'Portrait of {name}'**
  String characterDetailsPortraitLabel(String name);

  /// The character's other names, below its name; the placeholder is a comma-separated list.
  ///
  /// In en, this message translates to:
  /// **'Also known as {aliases}'**
  String characterDetailsAliases(String aliases);

  /// Section title above the character's biography.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get characterDetailsBio;

  /// Section title above origin, team, first appearance and powers.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get characterDetailsFacts;

  /// Label of the origin fact.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get characterDetailsFactOrigin;

  /// Label of the team fact.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get characterDetailsFactTeam;

  /// Label of the first appearance year fact.
  ///
  /// In en, this message translates to:
  /// **'First appeared'**
  String get characterDetailsFactFirstAppearance;

  /// Label of the powers fact; the value lists them.
  ///
  /// In en, this message translates to:
  /// **'Powers'**
  String get characterDetailsFactPowers;

  /// Section title above the stats chart.
  ///
  /// In en, this message translates to:
  /// **'Power stats'**
  String get characterDetailsStats;

  /// Screen-reader summary of the stats chart.
  ///
  /// In en, this message translates to:
  /// **'Power stats of {name}'**
  String characterDetailsStatsLabel(String name);

  /// Shown instead of the chart when the character has no stats.
  ///
  /// In en, this message translates to:
  /// **'No stats available.'**
  String get characterDetailsStatsEmpty;

  /// Power stat.
  ///
  /// In en, this message translates to:
  /// **'Intelligence'**
  String get characterDetailsStatIntelligence;

  /// Power stat.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get characterDetailsStatStrength;

  /// Power stat.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get characterDetailsStatSpeed;

  /// Power stat: how much punishment the character takes.
  ///
  /// In en, this message translates to:
  /// **'Durability'**
  String get characterDetailsStatDurability;

  /// Power stat: energy projection.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get characterDetailsStatEnergy;

  /// Power stat: fighting skill.
  ///
  /// In en, this message translates to:
  /// **'Combat'**
  String get characterDetailsStatCombat;

  /// Section title above the row of comics the character appears in.
  ///
  /// In en, this message translates to:
  /// **'Comics'**
  String get characterDetailsComics;

  /// Shown instead of the row when no comic features the character.
  ///
  /// In en, this message translates to:
  /// **'No comics yet.'**
  String get characterDetailsComicsEmpty;

  /// Favourite toggle while the character is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get characterDetailsFavouriteAdd;

  /// Favourite toggle while the character is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get characterDetailsFavouriteRemove;

  /// Inline error below the toggle after a failed write; the toggle is back where it was.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated. Please try again.'**
  String get characterDetailsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get characterDetailsFavouriteLoadFailed;
}

class _CharacterDetailsL10nDelegate extends LocalizationsDelegate<CharacterDetailsL10n> {
  const _CharacterDetailsL10nDelegate();

  @override
  Future<CharacterDetailsL10n> load(Locale locale) {
    return SynchronousFuture<CharacterDetailsL10n>(lookupCharacterDetailsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CharacterDetailsL10nDelegate old) => false;
}

CharacterDetailsL10n lookupCharacterDetailsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CharacterDetailsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CharacterDetailsL10nDe();
    case 'en': return CharacterDetailsL10nEn();
  }

  throw FlutterError(
    'CharacterDetailsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
