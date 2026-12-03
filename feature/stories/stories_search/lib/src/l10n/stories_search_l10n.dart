import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'stories_search_l10n_de.dart';
import 'stories_search_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoriesSearchL10n
/// returned by `StoriesSearchL10n.of(context)`.
///
/// Applications need to include `StoriesSearchL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/stories_search_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoriesSearchL10n.localizationsDelegates,
///   supportedLocales: StoriesSearchL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoriesSearchL10n.supportedLocales
/// property.
abstract class StoriesSearchL10n {
  StoriesSearchL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoriesSearchL10n of(BuildContext context) {
    return Localizations.of<StoriesSearchL10n>(context, StoriesSearchL10n)!;
  }

  static const LocalizationsDelegate<StoriesSearchL10n> delegate = _StoriesSearchL10nDelegate();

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
  /// **'Search stories'**
  String get storiesSearchTitle;

  /// Placeholder and accessible name of the search field.
  ///
  /// In en, this message translates to:
  /// **'Search stories by title'**
  String get storiesSearchFieldLabel;

  /// Accessible name of the button that empties the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get storiesSearchClearQuery;

  /// Accessible name of the group of sort chips.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get storiesSearchSortLabel;

  /// Sort chip: by title, A to Z.
  ///
  /// In en, this message translates to:
  /// **'Title A–Z'**
  String get storiesSearchSortTitleAscending;

  /// Sort chip: by title, Z to A.
  ///
  /// In en, this message translates to:
  /// **'Title Z–A'**
  String get storiesSearchSortTitleDescending;

  /// Screen-reader label while a search is in flight.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get storiesSearchSearching;

  /// Title when a search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No stories found'**
  String get storiesSearchEmptyTitle;

  /// Message below the no-results title.
  ///
  /// In en, this message translates to:
  /// **'No story’s title starts with “{query}”. Check the spelling.'**
  String storiesSearchEmptyMessage(String query);

  /// Title when the first page of a search fails.
  ///
  /// In en, this message translates to:
  /// **'The search failed'**
  String get storiesSearchErrorTitle;

  /// Footer text when a later page fails; Retry follows.
  ///
  /// In en, this message translates to:
  /// **'Could not load more stories.'**
  String get storiesSearchLoadMoreFailed;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading stories'**
  String get storiesSearchLoading;

  /// Section title above the recent searches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get storiesSearchRecent;

  /// Action beside the recent searches: forgets them all.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get storiesSearchClearRecent;

  /// Inline error below the recent searches after Clear failed.
  ///
  /// In en, this message translates to:
  /// **'Your recent searches could not be cleared. Please try again.'**
  String get storiesSearchClearFailed;

  /// Shown instead of the recent searches when there are none.
  ///
  /// In en, this message translates to:
  /// **'Search for stories by the start of their title.'**
  String get storiesSearchNoRecent;
}

class _StoriesSearchL10nDelegate extends LocalizationsDelegate<StoriesSearchL10n> {
  const _StoriesSearchL10nDelegate();

  @override
  Future<StoriesSearchL10n> load(Locale locale) {
    return SynchronousFuture<StoriesSearchL10n>(lookupStoriesSearchL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoriesSearchL10nDelegate old) => false;
}

StoriesSearchL10n lookupStoriesSearchL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoriesSearchL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoriesSearchL10nDe();
    case 'en': return StoriesSearchL10nEn();
  }

  throw FlutterError(
    'StoriesSearchL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
