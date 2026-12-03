import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'characters_list_l10n_de.dart';
import 'characters_list_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CharactersListL10n
/// returned by `CharactersListL10n.of(context)`.
///
/// Applications need to include `CharactersListL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/characters_list_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CharactersListL10n.localizationsDelegates,
///   supportedLocales: CharactersListL10n.supportedLocales,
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
/// be consistent with the languages listed in the CharactersListL10n.supportedLocales
/// property.
abstract class CharactersListL10n {
  CharactersListL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CharactersListL10n of(BuildContext context) {
    return Localizations.of<CharactersListL10n>(context, CharactersListL10n)!;
  }

  static const LocalizationsDelegate<CharactersListL10n> delegate = _CharactersListL10nDelegate();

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

  /// Title of the characters list.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get charactersListTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading characters'**
  String get charactersListLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No characters yet'**
  String get charactersListEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New characters will show up here.'**
  String get charactersListEmptyMessage;

  /// Title when the first page fails; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'Characters could not be loaded'**
  String get charactersListErrorTitle;

  /// Footer text when a later page fails; Retry follows.
  ///
  /// In en, this message translates to:
  /// **'Could not load more characters.'**
  String get charactersListLoadMoreFailed;

  /// Button on the preview that opens the character's full profile.
  ///
  /// In en, this message translates to:
  /// **'See full profile'**
  String get charactersListPreviewSeeFullProfile;

  /// Section title on the preview above the comics the character appears in.
  ///
  /// In en, this message translates to:
  /// **'Comics'**
  String get charactersListPreviewComics;

  /// Screen-reader label while the related comics load.
  ///
  /// In en, this message translates to:
  /// **'Loading comics'**
  String get charactersListPreviewComicsLoading;

  /// Shown when the character appears in no comic.
  ///
  /// In en, this message translates to:
  /// **'No comics yet.'**
  String get charactersListPreviewComicsEmpty;

  /// Shown when the related comics fail to load; Retry follows.
  ///
  /// In en, this message translates to:
  /// **'Comics could not be loaded.'**
  String get charactersListPreviewComicsFailed;

  /// Accessible name of the app bar action that opens the character search.
  ///
  /// In en, this message translates to:
  /// **'Search characters'**
  String get charactersListSearch;
}

class _CharactersListL10nDelegate extends LocalizationsDelegate<CharactersListL10n> {
  const _CharactersListL10nDelegate();

  @override
  Future<CharactersListL10n> load(Locale locale) {
    return SynchronousFuture<CharactersListL10n>(lookupCharactersListL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CharactersListL10nDelegate old) => false;
}

CharactersListL10n lookupCharactersListL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CharactersListL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CharactersListL10nDe();
    case 'en': return CharactersListL10nEn();
  }

  throw FlutterError(
    'CharactersListL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
