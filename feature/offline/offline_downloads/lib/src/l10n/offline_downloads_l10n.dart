import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'offline_downloads_l10n_de.dart';
import 'offline_downloads_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of OfflineDownloadsL10n
/// returned by `OfflineDownloadsL10n.of(context)`.
///
/// Applications need to include `OfflineDownloadsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/offline_downloads_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: OfflineDownloadsL10n.localizationsDelegates,
///   supportedLocales: OfflineDownloadsL10n.supportedLocales,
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
/// be consistent with the languages listed in the OfflineDownloadsL10n.supportedLocales
/// property.
abstract class OfflineDownloadsL10n {
  OfflineDownloadsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static OfflineDownloadsL10n of(BuildContext context) {
    return Localizations.of<OfflineDownloadsL10n>(context, OfflineDownloadsL10n)!;
  }

  static const LocalizationsDelegate<OfflineDownloadsL10n> delegate = _OfflineDownloadsL10nDelegate();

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

  /// Title of the downloads list.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get offlineDownloadsTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading downloads'**
  String get offlineDownloadsLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No downloads yet'**
  String get offlineDownloadsEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New downloads will show up here.'**
  String get offlineDownloadsEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Downloads could not be loaded'**
  String get offlineDownloadsErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more downloads.'**
  String get offlineDownloadsLoadMoreFailed;

  /// Button on the preview that opens the download's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get offlineDownloadsPreviewOpenDetails;
}

class _OfflineDownloadsL10nDelegate extends LocalizationsDelegate<OfflineDownloadsL10n> {
  const _OfflineDownloadsL10nDelegate();

  @override
  Future<OfflineDownloadsL10n> load(Locale locale) {
    return SynchronousFuture<OfflineDownloadsL10n>(lookupOfflineDownloadsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_OfflineDownloadsL10nDelegate old) => false;
}

OfflineDownloadsL10n lookupOfflineDownloadsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return OfflineDownloadsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return OfflineDownloadsL10nDe();
    case 'en': return OfflineDownloadsL10nEn();
  }

  throw FlutterError(
    'OfflineDownloadsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
