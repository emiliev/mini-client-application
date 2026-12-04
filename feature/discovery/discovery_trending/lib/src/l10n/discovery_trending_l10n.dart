import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'discovery_trending_l10n_de.dart';
import 'discovery_trending_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of DiscoveryTrendingL10n
/// returned by `DiscoveryTrendingL10n.of(context)`.
///
/// Applications need to include `DiscoveryTrendingL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/discovery_trending_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DiscoveryTrendingL10n.localizationsDelegates,
///   supportedLocales: DiscoveryTrendingL10n.supportedLocales,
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
/// be consistent with the languages listed in the DiscoveryTrendingL10n.supportedLocales
/// property.
abstract class DiscoveryTrendingL10n {
  DiscoveryTrendingL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DiscoveryTrendingL10n of(BuildContext context) {
    return Localizations.of<DiscoveryTrendingL10n>(context, DiscoveryTrendingL10n)!;
  }

  static const LocalizationsDelegate<DiscoveryTrendingL10n> delegate = _DiscoveryTrendingL10nDelegate();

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

  /// Title of the issues list.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get discoveryTrendingTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading issues'**
  String get discoveryTrendingLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No issues yet'**
  String get discoveryTrendingEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New issues will show up here.'**
  String get discoveryTrendingEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Issues could not be loaded'**
  String get discoveryTrendingErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more issues.'**
  String get discoveryTrendingLoadMoreFailed;

  /// Button on the preview that opens the issue's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get discoveryTrendingPreviewOpenDetails;

  /// How many issues the list holds (not shown yet; checks gen-l10n takes the plural).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No issues} =1{One issue} other{{count} issues}}'**
  String discoveryTrendingShown(int count);
}

class _DiscoveryTrendingL10nDelegate extends LocalizationsDelegate<DiscoveryTrendingL10n> {
  const _DiscoveryTrendingL10nDelegate();

  @override
  Future<DiscoveryTrendingL10n> load(Locale locale) {
    return SynchronousFuture<DiscoveryTrendingL10n>(lookupDiscoveryTrendingL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DiscoveryTrendingL10nDelegate old) => false;
}

DiscoveryTrendingL10n lookupDiscoveryTrendingL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return DiscoveryTrendingL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return DiscoveryTrendingL10nDe();
    case 'en': return DiscoveryTrendingL10nEn();
  }

  throw FlutterError(
    'DiscoveryTrendingL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
