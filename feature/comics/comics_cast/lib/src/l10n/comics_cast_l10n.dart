import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'comics_cast_l10n_de.dart';
import 'comics_cast_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ComicsCastL10n
/// returned by `ComicsCastL10n.of(context)`.
///
/// Applications need to include `ComicsCastL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/comics_cast_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ComicsCastL10n.localizationsDelegates,
///   supportedLocales: ComicsCastL10n.supportedLocales,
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
/// be consistent with the languages listed in the ComicsCastL10n.supportedLocales
/// property.
abstract class ComicsCastL10n {
  ComicsCastL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ComicsCastL10n of(BuildContext context) {
    return Localizations.of<ComicsCastL10n>(context, ComicsCastL10n)!;
  }

  static const LocalizationsDelegate<ComicsCastL10n> delegate = _ComicsCastL10nDelegate();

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
  /// **'Cast'**
  String get comicsCastTitle;

  /// Screen-reader label while the issue loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the issue'**
  String get comicsCastLoading;

  /// Title when the issue fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The issue could not be loaded'**
  String get comicsCastErrorTitle;

  /// Title when no issue has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Issue not found'**
  String get comicsCastNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This issue does not exist.'**
  String get comicsCastNotFoundMessage;

  /// Favourite toggle while the issue is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get comicsCastFavouriteAdd;

  /// Favourite toggle while the issue is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get comicsCastFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get comicsCastFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get comicsCastFavouriteLoadFailed;
}

class _ComicsCastL10nDelegate extends LocalizationsDelegate<ComicsCastL10n> {
  const _ComicsCastL10nDelegate();

  @override
  Future<ComicsCastL10n> load(Locale locale) {
    return SynchronousFuture<ComicsCastL10n>(lookupComicsCastL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ComicsCastL10nDelegate old) => false;
}

ComicsCastL10n lookupComicsCastL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ComicsCastL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ComicsCastL10nDe();
    case 'en': return ComicsCastL10nEn();
  }

  throw FlutterError(
    'ComicsCastL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
