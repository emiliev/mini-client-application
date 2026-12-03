import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'store_home_l10n_de.dart';
import 'store_home_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoreHomeL10n
/// returned by `StoreHomeL10n.of(context)`.
///
/// Applications need to include `StoreHomeL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/store_home_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoreHomeL10n.localizationsDelegates,
///   supportedLocales: StoreHomeL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoreHomeL10n.supportedLocales
/// property.
abstract class StoreHomeL10n {
  StoreHomeL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoreHomeL10n of(BuildContext context) {
    return Localizations.of<StoreHomeL10n>(context, StoreHomeL10n)!;
  }

  static const LocalizationsDelegate<StoreHomeL10n> delegate = _StoreHomeL10nDelegate();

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

  /// The store home's app bar title.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get storeHomeTitle;

  /// Header of the banners section.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get storeHomeBanners;

  /// Header of the deals section.
  ///
  /// In en, this message translates to:
  /// **'Deals'**
  String get storeHomeDeals;

  /// Header of the categories section.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get storeHomeCategories;

  /// Header of the featured products section.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get storeHomeFeatured;

  /// Header of the cart summary section.
  ///
  /// In en, this message translates to:
  /// **'Your cart'**
  String get storeHomeCart;

  /// Screen-reader label of a section's skeleton while it loads.
  ///
  /// In en, this message translates to:
  /// **'Loading {section}'**
  String storeHomeSectionLoading(String section);

  /// The banners section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The highlights could not be loaded.'**
  String get storeHomeBannersError;

  /// The deals section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The deals could not be loaded.'**
  String get storeHomeDealsError;

  /// The categories section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The categories could not be loaded.'**
  String get storeHomeCategoriesError;

  /// The featured section's error card title.
  ///
  /// In en, this message translates to:
  /// **'The featured comics could not be loaded.'**
  String get storeHomeFeaturedError;

  /// The cart section's error card title.
  ///
  /// In en, this message translates to:
  /// **'Your cart could not be loaded.'**
  String get storeHomeCartError;

  /// The banners section when the store has none.
  ///
  /// In en, this message translates to:
  /// **'No highlights right now.'**
  String get storeHomeBannersEmpty;

  /// The deals section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No deals right now.'**
  String get storeHomeDealsEmpty;

  /// The categories section when there are none.
  ///
  /// In en, this message translates to:
  /// **'No categories yet.'**
  String get storeHomeCategoriesEmpty;

  /// The featured section when there is nothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing is featured right now.'**
  String get storeHomeFeaturedEmpty;

  /// The cart section of a signed-in user with no items.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty.'**
  String get storeHomeCartEmpty;

  /// How long a running deal still runs, in whole days left (rounded down; 0 is less than a day). Ended deals are not shown.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Ends today} =1{Ends in 1 day} other{Ends in {days} days}}'**
  String storeHomeDealEndsIn(int days);

  /// A deal's discount badge (a minus sign, then the percentage).
  ///
  /// In en, this message translates to:
  /// **'−{percent}%'**
  String storeHomeDealDiscount(int percent);

  /// Screen-reader text of a deal's two prices (the struck-through one first).
  ///
  /// In en, this message translates to:
  /// **'Was {original}, now {price}'**
  String storeHomeDealPrices(String original, String price);

  /// How many comics a category has.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No comics} =1{1 comic} other{{count} comics}}'**
  String storeHomeCategoryCount(int count);

  /// How many items are in the cart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String storeHomeCartItems(int count);

  /// The cart's total, formatted money.
  ///
  /// In en, this message translates to:
  /// **'Total {total}'**
  String storeHomeCartTotal(String total);

  /// Opens the cart.
  ///
  /// In en, this message translates to:
  /// **'View cart'**
  String get storeHomeCartOpen;

  /// The cart section while nobody is signed in.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see your cart.'**
  String get storeHomeCartSignedOut;

  /// Asks the app to sign someone in, to show their cart.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get storeHomeCartSignIn;

  /// The cart section while the app signs someone in.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you to sign in.'**
  String get storeHomeCartSigningIn;

  /// The category page's title while its name is not known.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get storeCategoryTitle;

  /// Screen-reader label while a category's products load.
  ///
  /// In en, this message translates to:
  /// **'Loading products'**
  String get storeCategoryLoading;

  /// Title of an empty category.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get storeCategoryEmptyTitle;

  /// Message of an empty category.
  ///
  /// In en, this message translates to:
  /// **'This category has no comics for sale right now.'**
  String get storeCategoryEmptyMessage;

  /// Title of the category page when its first page failed.
  ///
  /// In en, this message translates to:
  /// **'The products could not be loaded'**
  String get storeCategoryErrorTitle;

  /// The footer when a later page of products failed.
  ///
  /// In en, this message translates to:
  /// **'More products could not be loaded.'**
  String get storeCategoryLoadMoreFailed;

  /// Title for a category id the store does not know.
  ///
  /// In en, this message translates to:
  /// **'This category is not in the store'**
  String get storeCategoryNotFoundTitle;

  /// Message for a category id the store does not know.
  ///
  /// In en, this message translates to:
  /// **'It may have been renamed or removed.'**
  String get storeCategoryNotFoundMessage;
}

class _StoreHomeL10nDelegate extends LocalizationsDelegate<StoreHomeL10n> {
  const _StoreHomeL10nDelegate();

  @override
  Future<StoreHomeL10n> load(Locale locale) {
    return SynchronousFuture<StoreHomeL10n>(lookupStoreHomeL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoreHomeL10nDelegate old) => false;
}

StoreHomeL10n lookupStoreHomeL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoreHomeL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoreHomeL10nDe();
    case 'en': return StoreHomeL10nEn();
  }

  throw FlutterError(
    'StoreHomeL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
