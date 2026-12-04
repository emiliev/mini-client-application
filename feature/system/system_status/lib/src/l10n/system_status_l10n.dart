import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'system_status_l10n_de.dart';
import 'system_status_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SystemStatusL10n
/// returned by `SystemStatusL10n.of(context)`.
///
/// Applications need to include `SystemStatusL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/system_status_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SystemStatusL10n.localizationsDelegates,
///   supportedLocales: SystemStatusL10n.supportedLocales,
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
/// be consistent with the languages listed in the SystemStatusL10n.supportedLocales
/// property.
abstract class SystemStatusL10n {
  SystemStatusL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SystemStatusL10n of(BuildContext context) {
    return Localizations.of<SystemStatusL10n>(context, SystemStatusL10n)!;
  }

  static const LocalizationsDelegate<SystemStatusL10n> delegate = _SystemStatusL10nDelegate();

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

  /// Title of the service page before the service has loaded.
  ///
  /// In en, this message translates to:
  /// **'System status'**
  String get systemStatusTitle;

  /// Screen-reader label while the service loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the service'**
  String get systemStatusLoading;

  /// Title when the service fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The service could not be loaded'**
  String get systemStatusErrorTitle;

  /// Title when no service has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Service not found'**
  String get systemStatusNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This service does not exist.'**
  String get systemStatusNotFoundMessage;

  /// Favourite toggle while the service is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get systemStatusFavouriteAdd;

  /// Favourite toggle while the service is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get systemStatusFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get systemStatusFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get systemStatusFavouriteLoadFailed;
}

class _SystemStatusL10nDelegate extends LocalizationsDelegate<SystemStatusL10n> {
  const _SystemStatusL10nDelegate();

  @override
  Future<SystemStatusL10n> load(Locale locale) {
    return SynchronousFuture<SystemStatusL10n>(lookupSystemStatusL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SystemStatusL10nDelegate old) => false;
}

SystemStatusL10n lookupSystemStatusL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return SystemStatusL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return SystemStatusL10nDe();
    case 'en': return SystemStatusL10nEn();
  }

  throw FlutterError(
    'SystemStatusL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
