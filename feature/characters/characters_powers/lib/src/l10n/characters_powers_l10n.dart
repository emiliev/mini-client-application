import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'characters_powers_l10n_de.dart';
import 'characters_powers_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CharactersPowersL10n
/// returned by `CharactersPowersL10n.of(context)`.
///
/// Applications need to include `CharactersPowersL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/characters_powers_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CharactersPowersL10n.localizationsDelegates,
///   supportedLocales: CharactersPowersL10n.supportedLocales,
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
/// be consistent with the languages listed in the CharactersPowersL10n.supportedLocales
/// property.
abstract class CharactersPowersL10n {
  CharactersPowersL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CharactersPowersL10n of(BuildContext context) {
    return Localizations.of<CharactersPowersL10n>(context, CharactersPowersL10n)!;
  }

  static const LocalizationsDelegate<CharactersPowersL10n> delegate = _CharactersPowersL10nDelegate();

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

  /// Title of the power page before the power has loaded.
  ///
  /// In en, this message translates to:
  /// **'Power'**
  String get charactersPowersTitle;

  /// Screen-reader label while the power loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the power'**
  String get charactersPowersLoading;

  /// Title when the power fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The power could not be loaded'**
  String get charactersPowersErrorTitle;

  /// Title when no power has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Power not found'**
  String get charactersPowersNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This power does not exist.'**
  String get charactersPowersNotFoundMessage;

  /// Favourite toggle while the power is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get charactersPowersFavouriteAdd;

  /// Favourite toggle while the power is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get charactersPowersFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get charactersPowersFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get charactersPowersFavouriteLoadFailed;
}

class _CharactersPowersL10nDelegate extends LocalizationsDelegate<CharactersPowersL10n> {
  const _CharactersPowersL10nDelegate();

  @override
  Future<CharactersPowersL10n> load(Locale locale) {
    return SynchronousFuture<CharactersPowersL10n>(lookupCharactersPowersL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CharactersPowersL10nDelegate old) => false;
}

CharactersPowersL10n lookupCharactersPowersL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CharactersPowersL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CharactersPowersL10nDe();
    case 'en': return CharactersPowersL10nEn();
  }

  throw FlutterError(
    'CharactersPowersL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
