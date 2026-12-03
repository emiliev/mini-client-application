import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'comics_details_l10n_de.dart';
import 'comics_details_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ComicsDetailsL10n
/// returned by `ComicsDetailsL10n.of(context)`.
///
/// Applications need to include `ComicsDetailsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/comics_details_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ComicsDetailsL10n.localizationsDelegates,
///   supportedLocales: ComicsDetailsL10n.supportedLocales,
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
/// be consistent with the languages listed in the ComicsDetailsL10n.supportedLocales
/// property.
abstract class ComicsDetailsL10n {
  ComicsDetailsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ComicsDetailsL10n of(BuildContext context) {
    return Localizations.of<ComicsDetailsL10n>(context, ComicsDetailsL10n)!;
  }

  static const LocalizationsDelegate<ComicsDetailsL10n> delegate = _ComicsDetailsL10nDelegate();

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

  /// Title of the comic page before the comic has loaded.
  ///
  /// In en, this message translates to:
  /// **'Comic'**
  String get comicsDetailsTitle;

  /// Screen-reader label while the comic loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the comic'**
  String get comicsDetailsLoading;

  /// Title when the comic fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The comic could not be loaded'**
  String get comicsDetailsErrorTitle;

  /// Title when no comic has the requested id.
  ///
  /// In en, this message translates to:
  /// **'Comic not found'**
  String get comicsDetailsNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This comic does not exist or is no longer available.'**
  String get comicsDetailsNotFoundMessage;

  /// The comic's issue number below its title.
  ///
  /// In en, this message translates to:
  /// **'Issue #{number}'**
  String comicsDetailsIssue(int number);

  /// Screen-reader label of the cover image; tapping it opens the cover full size.
  ///
  /// In en, this message translates to:
  /// **'Cover of {title}'**
  String comicsDetailsCoverLabel(String title);

  /// Section title above the comic's description.
  ///
  /// In en, this message translates to:
  /// **'Synopsis'**
  String get comicsDetailsSynopsis;

  /// Section title above issue, price, pages and release date.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get comicsDetailsFacts;

  /// Label of the issue number fact.
  ///
  /// In en, this message translates to:
  /// **'Issue'**
  String get comicsDetailsFactIssue;

  /// Value of the issue number fact.
  ///
  /// In en, this message translates to:
  /// **'#{number}'**
  String comicsDetailsFactIssueValue(int number);

  /// Label of the cover price fact.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get comicsDetailsFactPrice;

  /// Label of the page count fact.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get comicsDetailsFactPages;

  /// Label of the release date fact.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get comicsDetailsFactReleased;

  /// Section title above the comic's credits.
  ///
  /// In en, this message translates to:
  /// **'Creators'**
  String get comicsDetailsCreators;

  /// Section title above the comic's cast.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get comicsDetailsCharacters;

  /// Credit role.
  ///
  /// In en, this message translates to:
  /// **'Writer'**
  String get comicsDetailsRoleWriter;

  /// Credit role: draws the pages in pencil.
  ///
  /// In en, this message translates to:
  /// **'Penciller'**
  String get comicsDetailsRolePenciller;

  /// Credit role: inks the pencils.
  ///
  /// In en, this message translates to:
  /// **'Inker'**
  String get comicsDetailsRoleInker;

  /// Credit role.
  ///
  /// In en, this message translates to:
  /// **'Colorist'**
  String get comicsDetailsRoleColorist;

  /// Credit role: draws the lettering and balloons.
  ///
  /// In en, this message translates to:
  /// **'Letterer'**
  String get comicsDetailsRoleLetterer;

  /// Credit role.
  ///
  /// In en, this message translates to:
  /// **'Cover artist'**
  String get comicsDetailsRoleCoverArtist;

  /// Favourite toggle while the comic is not a favourite.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get comicsDetailsFavouriteAdd;

  /// Favourite toggle while the comic is a favourite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get comicsDetailsFavouriteRemove;

  /// Inline error below the toggle after a failed write; the toggle is back where it was.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be updated. Please try again.'**
  String get comicsDetailsFavouriteSaveFailed;

  /// Inline error below the toggle when reading the favourite failed.
  ///
  /// In en, this message translates to:
  /// **'Your favourites could not be checked.'**
  String get comicsDetailsFavouriteLoadFailed;
}

class _ComicsDetailsL10nDelegate extends LocalizationsDelegate<ComicsDetailsL10n> {
  const _ComicsDetailsL10nDelegate();

  @override
  Future<ComicsDetailsL10n> load(Locale locale) {
    return SynchronousFuture<ComicsDetailsL10n>(lookupComicsDetailsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ComicsDetailsL10nDelegate old) => false;
}

ComicsDetailsL10n lookupComicsDetailsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ComicsDetailsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ComicsDetailsL10nDe();
    case 'en': return ComicsDetailsL10nEn();
  }

  throw FlutterError(
    'ComicsDetailsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
