import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'discovery_search_l10n_de.dart';
import 'discovery_search_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DiscoverySearchL10n
/// returned by `DiscoverySearchL10n.of(context)`.
///
/// Applications need to include `DiscoverySearchL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/discovery_search_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DiscoverySearchL10n.localizationsDelegates,
///   supportedLocales: DiscoverySearchL10n.supportedLocales,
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
/// be consistent with the languages listed in the DiscoverySearchL10n.supportedLocales
/// property.
abstract class DiscoverySearchL10n {
  DiscoverySearchL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DiscoverySearchL10n of(BuildContext context) {
    return Localizations.of<DiscoverySearchL10n>(context, DiscoverySearchL10n)!;
  }

  static const LocalizationsDelegate<DiscoverySearchL10n> delegate = _DiscoverySearchL10nDelegate();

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
  /// **'Search'**
  String get discoverySearchTitle;

  /// Placeholder and accessible name of the search field.
  ///
  /// In en, this message translates to:
  /// **'Search characters and comics'**
  String get discoverySearchFieldLabel;

  /// Accessible name of the button that empties the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get discoverySearchClearQuery;

  /// Type chip: show characters and comics.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get discoverySearchFilterAll;

  /// Type chip: show only the characters among the results.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get discoverySearchCharacters;

  /// Type chip: show only the comics among the results.
  ///
  /// In en, this message translates to:
  /// **'Comics'**
  String get discoverySearchComics;

  /// Section title above the characters among the results; count is the number of matches.
  ///
  /// In en, this message translates to:
  /// **'Characters ({count})'**
  String discoverySearchCharactersSection(int count);

  /// Section title above the comics among the results; count is the number of matches.
  ///
  /// In en, this message translates to:
  /// **'Comics ({count})'**
  String discoverySearchComicsSection(int count);

  /// Action beside a section title: shows only that section, with all its loaded results (shown of them; the title has the total).
  ///
  /// In en, this message translates to:
  /// **'Show {shown}'**
  String discoverySearchShowMore(int shown);

  /// Below a section that shows fewer results than it has matches.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total}'**
  String discoverySearchShowing(int shown, int total);

  /// Screen-reader label while a search is in flight.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get discoverySearchSearching;

  /// Title when a search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get discoverySearchEmptyTitle;

  /// Message below the no-results title.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”. Check the spelling or try another name.'**
  String discoverySearchEmptyMessage(String query);

  /// In the characters section when only comics matched.
  ///
  /// In en, this message translates to:
  /// **'No characters match “{query}”.'**
  String discoverySearchNoCharacters(String query);

  /// In the comics section when only characters matched.
  ///
  /// In en, this message translates to:
  /// **'No comics match “{query}”.'**
  String discoverySearchNoComics(String query);

  /// Title when a search fails; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The search failed'**
  String get discoverySearchErrorTitle;

  /// Section title above the recent searches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get discoverySearchRecent;

  /// Action beside the recent searches: forgets them all.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get discoverySearchClearRecent;

  /// Inline error below the recent searches after Clear failed; they are still there.
  ///
  /// In en, this message translates to:
  /// **'Your recent searches could not be cleared. Please try again.'**
  String get discoverySearchClearFailed;

  /// Shown instead of the recent searches when there are none.
  ///
  /// In en, this message translates to:
  /// **'Search for characters and comics by name.'**
  String get discoverySearchNoRecent;
}

class _DiscoverySearchL10nDelegate extends LocalizationsDelegate<DiscoverySearchL10n> {
  const _DiscoverySearchL10nDelegate();

  @override
  Future<DiscoverySearchL10n> load(Locale locale) {
    return SynchronousFuture<DiscoverySearchL10n>(lookupDiscoverySearchL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DiscoverySearchL10nDelegate old) => false;
}

DiscoverySearchL10n lookupDiscoverySearchL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return DiscoverySearchL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return DiscoverySearchL10nDe();
    case 'en': return DiscoverySearchL10nEn();
  }

  throw FlutterError(
    'DiscoverySearchL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
