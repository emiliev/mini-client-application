import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'profile_avatar_picker_l10n_de.dart';
import 'profile_avatar_picker_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ProfileAvatarPickerL10n
/// returned by `ProfileAvatarPickerL10n.of(context)`.
///
/// Applications need to include `ProfileAvatarPickerL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/profile_avatar_picker_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ProfileAvatarPickerL10n.localizationsDelegates,
///   supportedLocales: ProfileAvatarPickerL10n.supportedLocales,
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
/// be consistent with the languages listed in the ProfileAvatarPickerL10n.supportedLocales
/// property.
abstract class ProfileAvatarPickerL10n {
  ProfileAvatarPickerL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ProfileAvatarPickerL10n of(BuildContext context) {
    return Localizations.of<ProfileAvatarPickerL10n>(context, ProfileAvatarPickerL10n)!;
  }

  static const LocalizationsDelegate<ProfileAvatarPickerL10n> delegate = _ProfileAvatarPickerL10nDelegate();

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

  /// Title of the avatar page before the avatar has loaded.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get profileAvatarPickerTitle;

  /// Screen-reader label while the avatar loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the avatar'**
  String get profileAvatarPickerLoading;

  /// Title when the avatar fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The avatar could not be loaded'**
  String get profileAvatarPickerErrorTitle;

  /// Title when no avatar has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Avatar not found'**
  String get profileAvatarPickerNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This avatar does not exist.'**
  String get profileAvatarPickerNotFoundMessage;

  /// Favourite toggle while the avatar is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get profileAvatarPickerFavouriteAdd;

  /// Favourite toggle while the avatar is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get profileAvatarPickerFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get profileAvatarPickerFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get profileAvatarPickerFavouriteLoadFailed;
}

class _ProfileAvatarPickerL10nDelegate extends LocalizationsDelegate<ProfileAvatarPickerL10n> {
  const _ProfileAvatarPickerL10nDelegate();

  @override
  Future<ProfileAvatarPickerL10n> load(Locale locale) {
    return SynchronousFuture<ProfileAvatarPickerL10n>(lookupProfileAvatarPickerL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ProfileAvatarPickerL10nDelegate old) => false;
}

ProfileAvatarPickerL10n lookupProfileAvatarPickerL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ProfileAvatarPickerL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ProfileAvatarPickerL10nDe();
    case 'en': return ProfileAvatarPickerL10nEn();
  }

  throw FlutterError(
    'ProfileAvatarPickerL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
