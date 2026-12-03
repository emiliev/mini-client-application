import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'events_chronology_l10n_de.dart';
import 'events_chronology_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of EventsChronologyL10n
/// returned by `EventsChronologyL10n.of(context)`.
///
/// Applications need to include `EventsChronologyL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/events_chronology_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: EventsChronologyL10n.localizationsDelegates,
///   supportedLocales: EventsChronologyL10n.supportedLocales,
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
/// be consistent with the languages listed in the EventsChronologyL10n.supportedLocales
/// property.
abstract class EventsChronologyL10n {
  EventsChronologyL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static EventsChronologyL10n of(BuildContext context) {
    return Localizations.of<EventsChronologyL10n>(context, EventsChronologyL10n)!;
  }

  static const LocalizationsDelegate<EventsChronologyL10n> delegate = _EventsChronologyL10nDelegate();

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

  /// Title of the events list.
  ///
  /// In en, this message translates to:
  /// **'Chronology'**
  String get eventsChronologyTitle;

  /// Screen-reader label while the first page loads.
  ///
  /// In en, this message translates to:
  /// **'Loading events'**
  String get eventsChronologyLoading;

  /// Title of the empty list.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get eventsChronologyEmptyTitle;

  /// Message below the empty-list title.
  ///
  /// In en, this message translates to:
  /// **'New events will show up here.'**
  String get eventsChronologyEmptyMessage;

  /// Title when the first page fails.
  ///
  /// In en, this message translates to:
  /// **'Events could not be loaded'**
  String get eventsChronologyErrorTitle;

  /// Footer text when a later page fails.
  ///
  /// In en, this message translates to:
  /// **'Could not load more events.'**
  String get eventsChronologyLoadMoreFailed;

  /// Button on the preview that opens the event's page.
  ///
  /// In en, this message translates to:
  /// **'Open details'**
  String get eventsChronologyPreviewOpenDetails;
}

class _EventsChronologyL10nDelegate extends LocalizationsDelegate<EventsChronologyL10n> {
  const _EventsChronologyL10nDelegate();

  @override
  Future<EventsChronologyL10n> load(Locale locale) {
    return SynchronousFuture<EventsChronologyL10n>(lookupEventsChronologyL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_EventsChronologyL10nDelegate old) => false;
}

EventsChronologyL10n lookupEventsChronologyL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return EventsChronologyL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return EventsChronologyL10nDe();
    case 'en': return EventsChronologyL10nEn();
  }

  throw FlutterError(
    'EventsChronologyL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
