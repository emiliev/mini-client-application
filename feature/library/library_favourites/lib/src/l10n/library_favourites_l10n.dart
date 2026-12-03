import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'library_favourites_l10n_de.dart';
import 'library_favourites_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of LibraryFavouritesL10n
/// returned by `LibraryFavouritesL10n.of(context)`.
///
/// Applications need to include `LibraryFavouritesL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/library_favourites_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: LibraryFavouritesL10n.localizationsDelegates,
///   supportedLocales: LibraryFavouritesL10n.supportedLocales,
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
/// be consistent with the languages listed in the LibraryFavouritesL10n.supportedLocales
/// property.
abstract class LibraryFavouritesL10n {
  LibraryFavouritesL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static LibraryFavouritesL10n of(BuildContext context) {
    return Localizations.of<LibraryFavouritesL10n>(context, LibraryFavouritesL10n)!;
  }

  static const LocalizationsDelegate<LibraryFavouritesL10n> delegate = _LibraryFavouritesL10nDelegate();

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

  /// Title of the favourites list.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get libraryFavouritesTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading favourites'**
  String get libraryFavouritesLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No favourites yet'**
  String get libraryFavouritesEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New favourites will show up here.'**
  String get libraryFavouritesEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Favourites could not be loaded'**
  String get libraryFavouritesErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more favourites.'**
  String get libraryFavouritesLoadMoreFailed;

  /// Button on the preview that opens the favourite's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get libraryFavouritesPreviewOpenDetails;
}

class _LibraryFavouritesL10nDelegate extends LocalizationsDelegate<LibraryFavouritesL10n> {
  const _LibraryFavouritesL10nDelegate();

  @override
  Future<LibraryFavouritesL10n> load(Locale locale) {
    return SynchronousFuture<LibraryFavouritesL10n>(lookupLibraryFavouritesL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_LibraryFavouritesL10nDelegate old) => false;
}

LibraryFavouritesL10n lookupLibraryFavouritesL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return LibraryFavouritesL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return LibraryFavouritesL10nDe();
    case 'en': return LibraryFavouritesL10nEn();
  }

  throw FlutterError(
    'LibraryFavouritesL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
