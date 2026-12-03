import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'creators_list_l10n_de.dart';
import 'creators_list_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CreatorsListL10n
/// returned by `CreatorsListL10n.of(context)`.
///
/// Applications need to include `CreatorsListL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/creators_list_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CreatorsListL10n.localizationsDelegates,
///   supportedLocales: CreatorsListL10n.supportedLocales,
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
/// be consistent with the languages listed in the CreatorsListL10n.supportedLocales
/// property.
abstract class CreatorsListL10n {
  CreatorsListL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CreatorsListL10n of(BuildContext context) {
    return Localizations.of<CreatorsListL10n>(context, CreatorsListL10n)!;
  }

  static const LocalizationsDelegate<CreatorsListL10n> delegate = _CreatorsListL10nDelegate();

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

  /// Title of the creators list.
  ///
  /// In en, this message translates to:
  /// **'Creators'**
  String get creatorsListTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading creators'**
  String get creatorsListLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No creators yet'**
  String get creatorsListEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New creators will show up here.'**
  String get creatorsListEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Creators could not be loaded'**
  String get creatorsListErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more creators.'**
  String get creatorsListLoadMoreFailed;

  /// Button on the preview that opens the creator's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get creatorsListPreviewOpenDetails;
}

class _CreatorsListL10nDelegate extends LocalizationsDelegate<CreatorsListL10n> {
  const _CreatorsListL10nDelegate();

  @override
  Future<CreatorsListL10n> load(Locale locale) {
    return SynchronousFuture<CreatorsListL10n>(lookupCreatorsListL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CreatorsListL10nDelegate old) => false;
}

CreatorsListL10n lookupCreatorsListL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CreatorsListL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CreatorsListL10nDe();
    case 'en': return CreatorsListL10nEn();
  }

  throw FlutterError(
    'CreatorsListL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
