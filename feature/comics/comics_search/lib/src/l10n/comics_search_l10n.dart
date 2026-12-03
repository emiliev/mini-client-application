import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'comics_search_l10n_de.dart';
import 'comics_search_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ComicsSearchL10n
/// returned by `ComicsSearchL10n.of(context)`.
///
/// Applications need to include `ComicsSearchL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/comics_search_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ComicsSearchL10n.localizationsDelegates,
///   supportedLocales: ComicsSearchL10n.supportedLocales,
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
/// be consistent with the languages listed in the ComicsSearchL10n.supportedLocales
/// property.
abstract class ComicsSearchL10n {
  ComicsSearchL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ComicsSearchL10n of(BuildContext context) {
    return Localizations.of<ComicsSearchL10n>(context, ComicsSearchL10n)!;
  }

  static const LocalizationsDelegate<ComicsSearchL10n> delegate = _ComicsSearchL10nDelegate();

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

  /// Title of the search page.
  ///
  /// In en, this message translates to:
  /// **'Search comics'**
  String get comicsSearchTitle;

  /// Placeholder and accessible name of the search field.
  ///
  /// In en, this message translates to:
  /// **'Search issues by title'**
  String get comicsSearchFieldLabel;

  /// Accessible name of the button that empties the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get comicsSearchClearQuery;

  /// Accessible name of the group of sort chips.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get comicsSearchSortLabel;

  /// Sort chip: by title, A to Z.
  ///
  /// In en, this message translates to:
  /// **'Title A–Z'**
  String get comicsSearchSortTitleAscending;

  /// Sort chip: by title, Z to A.
  ///
  /// In en, this message translates to:
  /// **'Title Z–A'**
  String get comicsSearchSortTitleDescending;

  /// Screen-reader label while a search is in flight.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get comicsSearchSearching;

  /// Title when a search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No issues found'**
  String get comicsSearchEmptyTitle;

  /// Message below the no-results title.
  ///
  /// In en, this message translates to:
  /// **'No issue’s title starts with “{query}”. Check the spelling.'**
  String comicsSearchEmptyMessage(String query);

  /// Title when the first page of a search fails.
  ///
  /// In en, this message translates to:
  /// **'The search failed'**
  String get comicsSearchErrorTitle;

  /// Footer text when a later page fails; Retry follows.
  ///
  /// In en, this message translates to:
  /// **'Could not load more issues.'**
  String get comicsSearchLoadMoreFailed;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading issues'**
  String get comicsSearchLoading;

  /// Section title above the recent searches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get comicsSearchRecent;

  /// Action beside the recent searches: forgets them all.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get comicsSearchClearRecent;

  /// Inline error below the recent searches after Clear failed.
  ///
  /// In en, this message translates to:
  /// **'Your recent searches could not be cleared. Please try again.'**
  String get comicsSearchClearFailed;

  /// Shown instead of the recent searches when there are none.
  ///
  /// In en, this message translates to:
  /// **'Search for issues by the start of their title.'**
  String get comicsSearchNoRecent;
}

class _ComicsSearchL10nDelegate extends LocalizationsDelegate<ComicsSearchL10n> {
  const _ComicsSearchL10nDelegate();

  @override
  Future<ComicsSearchL10n> load(Locale locale) {
    return SynchronousFuture<ComicsSearchL10n>(lookupComicsSearchL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ComicsSearchL10nDelegate old) => false;
}

ComicsSearchL10n lookupComicsSearchL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ComicsSearchL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ComicsSearchL10nDe();
    case 'en': return ComicsSearchL10nEn();
  }

  throw FlutterError(
    'ComicsSearchL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
