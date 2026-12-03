import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'teams_list_l10n_de.dart';
import 'teams_list_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of TeamsListL10n
/// returned by `TeamsListL10n.of(context)`.
///
/// Applications need to include `TeamsListL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/teams_list_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: TeamsListL10n.localizationsDelegates,
///   supportedLocales: TeamsListL10n.supportedLocales,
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
/// be consistent with the languages listed in the TeamsListL10n.supportedLocales
/// property.
abstract class TeamsListL10n {
  TeamsListL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static TeamsListL10n of(BuildContext context) {
    return Localizations.of<TeamsListL10n>(context, TeamsListL10n)!;
  }

  static const LocalizationsDelegate<TeamsListL10n> delegate = _TeamsListL10nDelegate();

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

  /// Title of the teams list.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get teamsListTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading teams'**
  String get teamsListLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No teams yet'**
  String get teamsListEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New teams will show up here.'**
  String get teamsListEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Teams could not be loaded'**
  String get teamsListErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more teams.'**
  String get teamsListLoadMoreFailed;

  /// Button on the preview that opens the team's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get teamsListPreviewOpenDetails;
}

class _TeamsListL10nDelegate extends LocalizationsDelegate<TeamsListL10n> {
  const _TeamsListL10nDelegate();

  @override
  Future<TeamsListL10n> load(Locale locale) {
    return SynchronousFuture<TeamsListL10n>(lookupTeamsListL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_TeamsListL10nDelegate old) => false;
}

TeamsListL10n lookupTeamsListL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return TeamsListL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return TeamsListL10nDe();
    case 'en': return TeamsListL10nEn();
  }

  throw FlutterError(
    'TeamsListL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
