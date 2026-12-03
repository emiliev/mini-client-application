import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'stories_details_l10n_de.dart';
import 'stories_details_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoriesDetailsL10n
/// returned by `StoriesDetailsL10n.of(context)`.
///
/// Applications need to include `StoriesDetailsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/stories_details_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoriesDetailsL10n.localizationsDelegates,
///   supportedLocales: StoriesDetailsL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoriesDetailsL10n.supportedLocales
/// property.
abstract class StoriesDetailsL10n {
  StoriesDetailsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoriesDetailsL10n of(BuildContext context) {
    return Localizations.of<StoriesDetailsL10n>(context, StoriesDetailsL10n)!;
  }

  static const LocalizationsDelegate<StoriesDetailsL10n> delegate = _StoriesDetailsL10nDelegate();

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

  /// Title of the story page before the story has loaded.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get storiesDetailsTitle;

  /// Screen-reader label while the story loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the story'**
  String get storiesDetailsLoading;

  /// Title when the story fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The story could not be loaded'**
  String get storiesDetailsErrorTitle;

  /// Title when no story has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Story not found'**
  String get storiesDetailsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This story does not exist.'**
  String get storiesDetailsNotFoundMessage;

  /// Favourite toggle while the story is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get storiesDetailsFavouriteAdd;

  /// Favourite toggle while the story is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get storiesDetailsFavouriteRemove;

  /// Inline error below the toggle after a failed write.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated.'**
  String get storiesDetailsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get storiesDetailsFavouriteLoadFailed;
}

class _StoriesDetailsL10nDelegate extends LocalizationsDelegate<StoriesDetailsL10n> {
  const _StoriesDetailsL10nDelegate();

  @override
  Future<StoriesDetailsL10n> load(Locale locale) {
    return SynchronousFuture<StoriesDetailsL10n>(lookupStoriesDetailsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoriesDetailsL10nDelegate old) => false;
}

StoriesDetailsL10n lookupStoriesDetailsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoriesDetailsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoriesDetailsL10nDe();
    case 'en': return StoriesDetailsL10nEn();
  }

  throw FlutterError(
    'StoriesDetailsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
