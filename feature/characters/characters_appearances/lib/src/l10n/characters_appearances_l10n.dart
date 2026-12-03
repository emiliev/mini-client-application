import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'characters_appearances_l10n_de.dart';
import 'characters_appearances_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CharactersAppearancesL10n
/// returned by `CharactersAppearancesL10n.of(context)`.
///
/// Applications need to include `CharactersAppearancesL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/characters_appearances_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CharactersAppearancesL10n.localizationsDelegates,
///   supportedLocales: CharactersAppearancesL10n.supportedLocales,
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
/// be consistent with the languages listed in the CharactersAppearancesL10n.supportedLocales
/// property.
abstract class CharactersAppearancesL10n {
  CharactersAppearancesL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CharactersAppearancesL10n of(BuildContext context) {
    return Localizations.of<CharactersAppearancesL10n>(context, CharactersAppearancesL10n)!;
  }

  static const LocalizationsDelegate<CharactersAppearancesL10n> delegate = _CharactersAppearancesL10nDelegate();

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

  /// Title of the appearances list.
  ///
  /// In en, this message translates to:
  /// **'Appearances'**
  String get charactersAppearancesTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading appearances'**
  String get charactersAppearancesLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No appearances yet'**
  String get charactersAppearancesEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New appearances will show up here.'**
  String get charactersAppearancesEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Appearances could not be loaded'**
  String get charactersAppearancesErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more appearances.'**
  String get charactersAppearancesLoadMoreFailed;

  /// Button on the preview that opens the appearance's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get charactersAppearancesPreviewOpenDetails;

  /// How many appearances the list holds (not shown yet; checks gen-l10n takes the plural).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No appearances} =1{One appearance} other{{count} appearances}}'**
  String charactersAppearancesShown(int count);
}

class _CharactersAppearancesL10nDelegate extends LocalizationsDelegate<CharactersAppearancesL10n> {
  const _CharactersAppearancesL10nDelegate();

  @override
  Future<CharactersAppearancesL10n> load(Locale locale) {
    return SynchronousFuture<CharactersAppearancesL10n>(lookupCharactersAppearancesL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CharactersAppearancesL10nDelegate old) => false;
}

CharactersAppearancesL10n lookupCharactersAppearancesL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CharactersAppearancesL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CharactersAppearancesL10nDe();
    case 'en': return CharactersAppearancesL10nEn();
  }

  throw FlutterError(
    'CharactersAppearancesL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
