import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'creators_search_l10n_de.dart';
import 'creators_search_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CreatorsSearchL10n
/// returned by `CreatorsSearchL10n.of(context)`.
///
/// Applications need to include `CreatorsSearchL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/creators_search_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CreatorsSearchL10n.localizationsDelegates,
///   supportedLocales: CreatorsSearchL10n.supportedLocales,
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
/// be consistent with the languages listed in the CreatorsSearchL10n.supportedLocales
/// property.
abstract class CreatorsSearchL10n {
  CreatorsSearchL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CreatorsSearchL10n of(BuildContext context) {
    return Localizations.of<CreatorsSearchL10n>(context, CreatorsSearchL10n)!;
  }

  static const LocalizationsDelegate<CreatorsSearchL10n> delegate = _CreatorsSearchL10nDelegate();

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
  /// **'Search creators'**
  String get creatorsSearchTitle;

  /// Placeholder and accessible name of the search field.
  ///
  /// In en, this message translates to:
  /// **'Search creators by name'**
  String get creatorsSearchFieldLabel;

  /// Accessible name of the button that empties the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get creatorsSearchClearQuery;

  /// Accessible name of the group of sort chips.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get creatorsSearchSortLabel;

  /// Sort chip: by name, A to Z.
  ///
  /// In en, this message translates to:
  /// **'Name A–Z'**
  String get creatorsSearchSortNameAscending;

  /// Sort chip: by name, Z to A.
  ///
  /// In en, this message translates to:
  /// **'Name Z–A'**
  String get creatorsSearchSortNameDescending;

  /// Screen-reader label while a search is in flight.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get creatorsSearchSearching;

  /// Title when a search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No creators found'**
  String get creatorsSearchEmptyTitle;

  /// Message below the no-results title.
  ///
  /// In en, this message translates to:
  /// **'No creator’s name starts with “{query}”. Check the spelling.'**
  String creatorsSearchEmptyMessage(String query);

  /// Title when the first page of a search fails.
  ///
  /// In en, this message translates to:
  /// **'The search failed'**
  String get creatorsSearchErrorTitle;

  /// Footer text when a later page fails; Retry follows.
  ///
  /// In en, this message translates to:
  /// **'Could not load more creators.'**
  String get creatorsSearchLoadMoreFailed;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading creators'**
  String get creatorsSearchLoading;

  /// Section title above the recent searches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get creatorsSearchRecent;

  /// Action beside the recent searches: forgets them all.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get creatorsSearchClearRecent;

  /// Inline error below the recent searches after Clear failed.
  ///
  /// In en, this message translates to:
  /// **'Your recent searches could not be cleared. Please try again.'**
  String get creatorsSearchClearFailed;

  /// Shown instead of the recent searches when there are none.
  ///
  /// In en, this message translates to:
  /// **'Search for creators by the start of their name.'**
  String get creatorsSearchNoRecent;
}

class _CreatorsSearchL10nDelegate extends LocalizationsDelegate<CreatorsSearchL10n> {
  const _CreatorsSearchL10nDelegate();

  @override
  Future<CreatorsSearchL10n> load(Locale locale) {
    return SynchronousFuture<CreatorsSearchL10n>(lookupCreatorsSearchL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CreatorsSearchL10nDelegate old) => false;
}

CreatorsSearchL10n lookupCreatorsSearchL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CreatorsSearchL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CreatorsSearchL10nDe();
    case 'en': return CreatorsSearchL10nEn();
  }

  throw FlutterError(
    'CreatorsSearchL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
