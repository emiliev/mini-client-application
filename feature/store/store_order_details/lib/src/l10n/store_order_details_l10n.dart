import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'store_order_details_l10n_de.dart';
import 'store_order_details_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoreOrderDetailsL10n
/// returned by `StoreOrderDetailsL10n.of(context)`.
///
/// Applications need to include `StoreOrderDetailsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/store_order_details_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoreOrderDetailsL10n.localizationsDelegates,
///   supportedLocales: StoreOrderDetailsL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoreOrderDetailsL10n.supportedLocales
/// property.
abstract class StoreOrderDetailsL10n {
  StoreOrderDetailsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoreOrderDetailsL10n of(BuildContext context) {
    return Localizations.of<StoreOrderDetailsL10n>(context, StoreOrderDetailsL10n)!;
  }

  static const LocalizationsDelegate<StoreOrderDetailsL10n> delegate = _StoreOrderDetailsL10nDelegate();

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

  /// Title of the purchase page before the purchase has loaded.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get storeOrderDetailsTitle;

  /// Screen-reader label while the purchase loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the purchase'**
  String get storeOrderDetailsLoading;

  /// Title when the purchase fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The purchase could not be loaded'**
  String get storeOrderDetailsErrorTitle;

  /// Title when no purchase has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Purchase not found'**
  String get storeOrderDetailsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This purchase does not exist.'**
  String get storeOrderDetailsNotFoundMessage;

  /// Favourite toggle while the purchase is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get storeOrderDetailsFavouriteAdd;

  /// Favourite toggle while the purchase is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get storeOrderDetailsFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get storeOrderDetailsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get storeOrderDetailsFavouriteLoadFailed;
}

class _StoreOrderDetailsL10nDelegate extends LocalizationsDelegate<StoreOrderDetailsL10n> {
  const _StoreOrderDetailsL10nDelegate();

  @override
  Future<StoreOrderDetailsL10n> load(Locale locale) {
    return SynchronousFuture<StoreOrderDetailsL10n>(lookupStoreOrderDetailsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoreOrderDetailsL10nDelegate old) => false;
}

StoreOrderDetailsL10n lookupStoreOrderDetailsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoreOrderDetailsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoreOrderDetailsL10nDe();
    case 'en': return StoreOrderDetailsL10nEn();
  }

  throw FlutterError(
    'StoreOrderDetailsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
