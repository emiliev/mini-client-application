import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'stories_arcs_l10n_de.dart';
import 'stories_arcs_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of StoriesArcsL10n
/// returned by `StoriesArcsL10n.of(context)`.
///
/// Applications need to include `StoriesArcsL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/stories_arcs_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: StoriesArcsL10n.localizationsDelegates,
///   supportedLocales: StoriesArcsL10n.supportedLocales,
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
/// be consistent with the languages listed in the StoriesArcsL10n.supportedLocales
/// property.
abstract class StoriesArcsL10n {
  StoriesArcsL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static StoriesArcsL10n of(BuildContext context) {
    return Localizations.of<StoriesArcsL10n>(context, StoriesArcsL10n)!;
  }

  static const LocalizationsDelegate<StoriesArcsL10n> delegate = _StoriesArcsL10nDelegate();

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

  /// Title of the arcs list.
  ///
  /// In en, this message translates to:
  /// **'Story arcs'**
  String get storiesArcsTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading arcs'**
  String get storiesArcsLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No arcs yet'**
  String get storiesArcsEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New arcs will show up here.'**
  String get storiesArcsEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Arcs could not be loaded'**
  String get storiesArcsErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more arcs.'**
  String get storiesArcsLoadMoreFailed;

  /// Button on the preview that opens the arc's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get storiesArcsPreviewOpenDetails;
}

class _StoriesArcsL10nDelegate extends LocalizationsDelegate<StoriesArcsL10n> {
  const _StoriesArcsL10nDelegate();

  @override
  Future<StoriesArcsL10n> load(Locale locale) {
    return SynchronousFuture<StoriesArcsL10n>(lookupStoriesArcsL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StoriesArcsL10nDelegate old) => false;
}

StoriesArcsL10n lookupStoriesArcsL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return StoriesArcsL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return StoriesArcsL10nDe();
    case 'en': return StoriesArcsL10nEn();
  }

  throw FlutterError(
    'StoriesArcsL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
