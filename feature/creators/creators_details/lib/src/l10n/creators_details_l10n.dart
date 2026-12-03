import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'creators_details_l10n_de.dart';
import 'creators_details_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CreatorsDetailsL10n
/// returned by `CreatorsDetailsL10n.of(context)`.
///
/// Applications need to include `CreatorsDetailsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/creators_details_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CreatorsDetailsL10n.localizationsDelegates,
///   supportedLocales: CreatorsDetailsL10n.supportedLocales,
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
/// be consistent with the languages listed in the CreatorsDetailsL10n.supportedLocales
/// property.
abstract class CreatorsDetailsL10n {
  CreatorsDetailsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CreatorsDetailsL10n of(BuildContext context) {
    return Localizations.of<CreatorsDetailsL10n>(context, CreatorsDetailsL10n)!;
  }

  static const LocalizationsDelegate<CreatorsDetailsL10n> delegate = _CreatorsDetailsL10nDelegate();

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

  /// Title of the creator page before the creator has loaded.
  ///
  /// In en, this message translates to:
  /// **'Creator'**
  String get creatorsDetailsTitle;

  /// Screen-reader label while the creator loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the creator'**
  String get creatorsDetailsLoading;

  /// Title when the creator fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The creator could not be loaded'**
  String get creatorsDetailsErrorTitle;

  /// Title when no creator has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Creator not found'**
  String get creatorsDetailsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This creator does not exist.'**
  String get creatorsDetailsNotFoundMessage;

  /// Favourite toggle while the creator is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get creatorsDetailsFavouriteAdd;

  /// Favourite toggle while the creator is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get creatorsDetailsFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get creatorsDetailsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get creatorsDetailsFavouriteLoadFailed;
}

class _CreatorsDetailsL10nDelegate extends LocalizationsDelegate<CreatorsDetailsL10n> {
  const _CreatorsDetailsL10nDelegate();

  @override
  Future<CreatorsDetailsL10n> load(Locale locale) {
    return SynchronousFuture<CreatorsDetailsL10n>(lookupCreatorsDetailsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CreatorsDetailsL10nDelegate old) => false;
}

CreatorsDetailsL10n lookupCreatorsDetailsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CreatorsDetailsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CreatorsDetailsL10nDe();
    case 'en': return CreatorsDetailsL10nEn();
  }

  throw FlutterError(
    'CreatorsDetailsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
