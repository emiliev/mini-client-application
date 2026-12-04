import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'store_catalog_l10n_de.dart';
import 'store_catalog_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoreCatalogL10n
/// returned by `StoreCatalogL10n.of(context)`.
///
/// Applications need to include `StoreCatalogL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/store_catalog_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoreCatalogL10n.localizationsDelegates,
///   supportedLocales: StoreCatalogL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoreCatalogL10n.supportedLocales
/// property.
abstract class StoreCatalogL10n {
  StoreCatalogL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoreCatalogL10n of(BuildContext context) {
    return Localizations.of<StoreCatalogL10n>(context, StoreCatalogL10n)!;
  }

  static const LocalizationsDelegate<StoreCatalogL10n> delegate = _StoreCatalogL10nDelegate();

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

  /// Title of the products list.
  ///
  /// In en, this message translates to:
  /// **'Catalogue'**
  String get storeCatalogTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading products'**
  String get storeCatalogLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get storeCatalogEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New products will show up here.'**
  String get storeCatalogEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Products could not be loaded'**
  String get storeCatalogErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more products.'**
  String get storeCatalogLoadMoreFailed;

  /// Button on the preview that opens the product's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get storeCatalogPreviewOpenDetails;
}

class _StoreCatalogL10nDelegate extends LocalizationsDelegate<StoreCatalogL10n> {
  const _StoreCatalogL10nDelegate();

  @override
  Future<StoreCatalogL10n> load(Locale locale) {
    return SynchronousFuture<StoreCatalogL10n>(lookupStoreCatalogL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoreCatalogL10nDelegate old) => false;
}

StoreCatalogL10n lookupStoreCatalogL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoreCatalogL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoreCatalogL10nDe();
    case 'en': return StoreCatalogL10nEn();
  }

  throw FlutterError(
    'StoreCatalogL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
