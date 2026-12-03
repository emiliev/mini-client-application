import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'series_progress_l10n_de.dart';
import 'series_progress_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SeriesProgressL10n
/// returned by `SeriesProgressL10n.of(context)`.
///
/// Applications need to include `SeriesProgressL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/series_progress_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SeriesProgressL10n.localizationsDelegates,
///   supportedLocales: SeriesProgressL10n.supportedLocales,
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
/// be consistent with the languages listed in the SeriesProgressL10n.supportedLocales
/// property.
abstract class SeriesProgressL10n {
  SeriesProgressL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SeriesProgressL10n of(BuildContext context) {
    return Localizations.of<SeriesProgressL10n>(context, SeriesProgressL10n)!;
  }

  static const LocalizationsDelegate<SeriesProgressL10n> delegate = _SeriesProgressL10nDelegate();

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
  /// **'Reading progress'**
  String get seriesProgressTitle;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String seriesProgressSectionLoading(String section);

  /// Header of the continue reading section.
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get seriesProgressContinueReading;

  /// The continue reading section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The issues could not be loaded.'**
  String get seriesProgressContinueReadingError;

  /// The continue reading section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No issues right now.'**
  String get seriesProgressContinueReadingEmpty;

  /// Header of the series i follow section.
  ///
  /// In en, this message translates to:
  /// **'Series I follow'**
  String get seriesProgressFollowing;

  /// The series i follow section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The runs could not be loaded.'**
  String get seriesProgressFollowingError;

  /// The series i follow section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No runs right now.'**
  String get seriesProgressFollowingEmpty;

  /// Header of the creators section.
  ///
  /// In en, this message translates to:
  /// **'Creators'**
  String get seriesProgressCreators;

  /// The creators section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The creators could not be loaded.'**
  String get seriesProgressCreatorsError;

  /// The creators section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No creators right now.'**
  String get seriesProgressCreatorsEmpty;
}

class _SeriesProgressL10nDelegate extends LocalizationsDelegate<SeriesProgressL10n> {
  const _SeriesProgressL10nDelegate();

  @override
  Future<SeriesProgressL10n> load(Locale locale) {
    return SynchronousFuture<SeriesProgressL10n>(lookupSeriesProgressL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SeriesProgressL10nDelegate old) => false;
}

SeriesProgressL10n lookupSeriesProgressL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return SeriesProgressL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return SeriesProgressL10nDe();
    case 'en': return SeriesProgressL10nEn();
  }

  throw FlutterError(
    'SeriesProgressL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
