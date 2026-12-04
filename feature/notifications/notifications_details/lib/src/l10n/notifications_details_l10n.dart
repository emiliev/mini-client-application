import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'notifications_details_l10n_de.dart';
import 'notifications_details_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of NotificationsDetailsL10n
/// returned by `NotificationsDetailsL10n.of(context)`.
///
/// Applications need to include `NotificationsDetailsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/notifications_details_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: NotificationsDetailsL10n.localizationsDelegates,
///   supportedLocales: NotificationsDetailsL10n.supportedLocales,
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
/// be consistent with the languages listed in the NotificationsDetailsL10n.supportedLocales
/// property.
abstract class NotificationsDetailsL10n {
  NotificationsDetailsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static NotificationsDetailsL10n of(BuildContext context) {
    return Localizations.of<NotificationsDetailsL10n>(context, NotificationsDetailsL10n)!;
  }

  static const LocalizationsDelegate<NotificationsDetailsL10n> delegate = _NotificationsDetailsL10nDelegate();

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

  /// Title of the alert page before the alert has loaded.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notificationsDetailsTitle;

  /// Screen-reader label while the alert loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the alert'**
  String get notificationsDetailsLoading;

  /// Title when the alert fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The alert could not be loaded'**
  String get notificationsDetailsErrorTitle;

  /// Title when no alert has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Alert not found'**
  String get notificationsDetailsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This alert does not exist.'**
  String get notificationsDetailsNotFoundMessage;

  /// Favourite toggle while the alert is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get notificationsDetailsFavouriteAdd;

  /// Favourite toggle while the alert is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get notificationsDetailsFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get notificationsDetailsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get notificationsDetailsFavouriteLoadFailed;
}

class _NotificationsDetailsL10nDelegate extends LocalizationsDelegate<NotificationsDetailsL10n> {
  const _NotificationsDetailsL10nDelegate();

  @override
  Future<NotificationsDetailsL10n> load(Locale locale) {
    return SynchronousFuture<NotificationsDetailsL10n>(lookupNotificationsDetailsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_NotificationsDetailsL10nDelegate old) => false;
}

NotificationsDetailsL10n lookupNotificationsDetailsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return NotificationsDetailsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return NotificationsDetailsL10nDe();
    case 'en': return NotificationsDetailsL10nEn();
  }

  throw FlutterError(
    'NotificationsDetailsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
