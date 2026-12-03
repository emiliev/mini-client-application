import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'library_collection_stats_l10n_de.dart';
import 'library_collection_stats_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of LibraryCollectionStatsL10n
/// returned by `LibraryCollectionStatsL10n.of(context)`.
///
/// Applications need to include `LibraryCollectionStatsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/library_collection_stats_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: LibraryCollectionStatsL10n.localizationsDelegates,
///   supportedLocales: LibraryCollectionStatsL10n.supportedLocales,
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
/// be consistent with the languages listed in the LibraryCollectionStatsL10n.supportedLocales
/// property.
abstract class LibraryCollectionStatsL10n {
  LibraryCollectionStatsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static LibraryCollectionStatsL10n of(BuildContext context) {
    return Localizations.of<LibraryCollectionStatsL10n>(context, LibraryCollectionStatsL10n)!;
  }

  static const LocalizationsDelegate<LibraryCollectionStatsL10n> delegate = _LibraryCollectionStatsL10nDelegate();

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
  /// **'Collection stats'**
  String get libraryCollectionStatsTitle;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String libraryCollectionStatsSectionLoading(String section);

  /// Header of the owned volumes section.
  ///
  /// In en, this message translates to:
  /// **'Owned volumes'**
  String get libraryCollectionStatsOwned;

  /// The owned volumes section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The volumes could not be loaded.'**
  String get libraryCollectionStatsOwnedError;

  /// The owned volumes section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No volumes right now.'**
  String get libraryCollectionStatsOwnedEmpty;

  /// Header of the reading lists section.
  ///
  /// In en, this message translates to:
  /// **'Reading lists'**
  String get libraryCollectionStatsShelves;

  /// The reading lists section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The shelves could not be loaded.'**
  String get libraryCollectionStatsShelvesError;

  /// The reading lists section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No shelves right now.'**
  String get libraryCollectionStatsShelvesEmpty;

  /// Header of the favourites section.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get libraryCollectionStatsFavourites;

  /// The favourites section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The favourites could not be loaded.'**
  String get libraryCollectionStatsFavouritesError;

  /// The favourites section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No favourites right now.'**
  String get libraryCollectionStatsFavouritesEmpty;
}

class _LibraryCollectionStatsL10nDelegate extends LocalizationsDelegate<LibraryCollectionStatsL10n> {
  const _LibraryCollectionStatsL10nDelegate();

  @override
  Future<LibraryCollectionStatsL10n> load(Locale locale) {
    return SynchronousFuture<LibraryCollectionStatsL10n>(lookupLibraryCollectionStatsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_LibraryCollectionStatsL10nDelegate old) => false;
}

LibraryCollectionStatsL10n lookupLibraryCollectionStatsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return LibraryCollectionStatsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return LibraryCollectionStatsL10nDe();
    case 'en': return LibraryCollectionStatsL10nEn();
  }

  throw FlutterError(
    'LibraryCollectionStatsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
