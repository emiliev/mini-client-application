import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'comics_credits_l10n_de.dart';
import 'comics_credits_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ComicsCreditsL10n
/// returned by `ComicsCreditsL10n.of(context)`.
///
/// Applications need to include `ComicsCreditsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/comics_credits_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ComicsCreditsL10n.localizationsDelegates,
///   supportedLocales: ComicsCreditsL10n.supportedLocales,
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
/// be consistent with the languages listed in the ComicsCreditsL10n.supportedLocales
/// property.
abstract class ComicsCreditsL10n {
  ComicsCreditsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ComicsCreditsL10n of(BuildContext context) {
    return Localizations.of<ComicsCreditsL10n>(context, ComicsCreditsL10n)!;
  }

  static const LocalizationsDelegate<ComicsCreditsL10n> delegate = _ComicsCreditsL10nDelegate();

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

  /// Title of the issue page before the issue has loaded.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get comicsCreditsTitle;

  /// Screen-reader label while the issue loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the issue'**
  String get comicsCreditsLoading;

  /// Title when the issue fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The issue could not be loaded'**
  String get comicsCreditsErrorTitle;

  /// Title when no issue has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Issue not found'**
  String get comicsCreditsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This issue does not exist.'**
  String get comicsCreditsNotFoundMessage;

  /// Favourite toggle while the issue is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get comicsCreditsFavouriteAdd;

  /// Favourite toggle while the issue is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get comicsCreditsFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get comicsCreditsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get comicsCreditsFavouriteLoadFailed;
}

class _ComicsCreditsL10nDelegate extends LocalizationsDelegate<ComicsCreditsL10n> {
  const _ComicsCreditsL10nDelegate();

  @override
  Future<ComicsCreditsL10n> load(Locale locale) {
    return SynchronousFuture<ComicsCreditsL10n>(lookupComicsCreditsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ComicsCreditsL10nDelegate old) => false;
}

ComicsCreditsL10n lookupComicsCreditsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ComicsCreditsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ComicsCreditsL10nDe();
    case 'en': return ComicsCreditsL10nEn();
  }

  throw FlutterError(
    'ComicsCreditsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
