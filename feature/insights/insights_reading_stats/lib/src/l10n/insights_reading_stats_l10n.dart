import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'insights_reading_stats_l10n_de.dart';
import 'insights_reading_stats_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of InsightsReadingStatsL10n
/// returned by `InsightsReadingStatsL10n.of(context)`.
///
/// Applications need to include `InsightsReadingStatsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/insights_reading_stats_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: InsightsReadingStatsL10n.localizationsDelegates,
///   supportedLocales: InsightsReadingStatsL10n.supportedLocales,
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
/// be consistent with the languages listed in the InsightsReadingStatsL10n.supportedLocales
/// property.
abstract class InsightsReadingStatsL10n {
  InsightsReadingStatsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static InsightsReadingStatsL10n of(BuildContext context) {
    return Localizations.of<InsightsReadingStatsL10n>(context, InsightsReadingStatsL10n)!;
  }

  static const LocalizationsDelegate<InsightsReadingStatsL10n> delegate = _InsightsReadingStatsL10nDelegate();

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
  /// **'Reading stats'**
  String get insightsReadingStatsTitle;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String insightsReadingStatsSectionLoading(String section);

  /// Header of the recently read section.
  ///
  /// In en, this message translates to:
  /// **'Recently read'**
  String get insightsReadingStatsRecent;

  /// The recently read section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The visits could not be loaded.'**
  String get insightsReadingStatsRecentError;

  /// The recently read section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No visits right now.'**
  String get insightsReadingStatsRecentEmpty;

  /// Header of the downloads section.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get insightsReadingStatsDownloads;

  /// The downloads section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The downloads could not be loaded.'**
  String get insightsReadingStatsDownloadsError;

  /// The downloads section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No downloads right now.'**
  String get insightsReadingStatsDownloadsEmpty;

  /// Header of the my collection section.
  ///
  /// In en, this message translates to:
  /// **'My collection'**
  String get insightsReadingStatsCollection;

  /// The my collection section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The volumes could not be loaded.'**
  String get insightsReadingStatsCollectionError;

  /// The my collection section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No volumes right now.'**
  String get insightsReadingStatsCollectionEmpty;
}

class _InsightsReadingStatsL10nDelegate extends LocalizationsDelegate<InsightsReadingStatsL10n> {
  const _InsightsReadingStatsL10nDelegate();

  @override
  Future<InsightsReadingStatsL10n> load(Locale locale) {
    return SynchronousFuture<InsightsReadingStatsL10n>(lookupInsightsReadingStatsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_InsightsReadingStatsL10nDelegate old) => false;
}

InsightsReadingStatsL10n lookupInsightsReadingStatsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return InsightsReadingStatsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return InsightsReadingStatsL10nDe();
    case 'en': return InsightsReadingStatsL10nEn();
  }

  throw FlutterError(
    'InsightsReadingStatsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
