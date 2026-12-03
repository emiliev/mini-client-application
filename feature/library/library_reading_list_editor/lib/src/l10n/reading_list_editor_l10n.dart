import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'reading_list_editor_l10n_de.dart';
import 'reading_list_editor_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ReadingListEditorL10n
/// returned by `ReadingListEditorL10n.of(context)`.
///
/// Applications need to include `ReadingListEditorL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/reading_list_editor_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ReadingListEditorL10n.localizationsDelegates,
///   supportedLocales: ReadingListEditorL10n.supportedLocales,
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
/// be consistent with the languages listed in the ReadingListEditorL10n.supportedLocales
/// property.
abstract class ReadingListEditorL10n {
  ReadingListEditorL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ReadingListEditorL10n of(BuildContext context) {
    return Localizations.of<ReadingListEditorL10n>(context, ReadingListEditorL10n)!;
  }

  static const LocalizationsDelegate<ReadingListEditorL10n> delegate = _ReadingListEditorL10nDelegate();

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

  /// App bar title while the editor opens, signs in or cannot continue.
  ///
  /// In en, this message translates to:
  /// **'Reading list'**
  String get readingListEditorTitle;

  /// App bar title of step 1 when a new list is created.
  ///
  /// In en, this message translates to:
  /// **'New reading list'**
  String get readingListEditorNewTitle;

  /// App bar title of step 1 when an existing list is edited.
  ///
  /// In en, this message translates to:
  /// **'Edit reading list'**
  String get readingListEditorEditTitle;

  /// Screen-reader label while the edited list loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the reading list'**
  String get readingListEditorLoading;

  /// Title while the app asks the user to sign in before the editor opens.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get readingListEditorSignInTitle;

  /// Message below the sign-in title.
  ///
  /// In en, this message translates to:
  /// **'Reading lists are saved to your account.'**
  String get readingListEditorSignInMessage;

  /// Title when the edited list does not exist or belongs to another user.
  ///
  /// In en, this message translates to:
  /// **'List not found'**
  String get readingListEditorNotFoundTitle;

  /// Message below the not-found title.
  ///
  /// In en, this message translates to:
  /// **'This reading list does not exist or is not yours.'**
  String get readingListEditorNotFoundMessage;

  /// Title when the edited list fails to load; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The reading list could not be loaded'**
  String get readingListEditorLoadErrorTitle;

  /// Title when the user signed out, or another user signed in, while editing.
  ///
  /// In en, this message translates to:
  /// **'You are no longer signed in as before'**
  String get readingListEditorSessionEndedTitle;

  /// Message below the session-ended title; a Close button follows.
  ///
  /// In en, this message translates to:
  /// **'The account changed while you were editing, so nothing more was saved.'**
  String get readingListEditorSessionEndedMessage;

  /// The wizard's step indicator.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String readingListEditorStep(int step, int total);

  /// Goes to the previous step.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get readingListEditorBack;

  /// Goes to the next step.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get readingListEditorNext;

  /// Finishes the wizard and saves a new list.
  ///
  /// In en, this message translates to:
  /// **'Create list'**
  String get readingListEditorCreate;

  /// Finishes the wizard and saves an edited list.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get readingListEditorSave;

  /// Screen-reader hint on a disabled Next or Finish.
  ///
  /// In en, this message translates to:
  /// **'Fix the fields above to continue'**
  String get readingListEditorBlockedHint;

  /// Heading of step 1's fields.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get readingListEditorDetailsTitle;

  /// Line below the details heading.
  ///
  /// In en, this message translates to:
  /// **'Name your list and choose who can see it.'**
  String get readingListEditorDetailsHint;

  /// Label of the list name field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get readingListEditorNameLabel;

  /// Label of the list description field.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get readingListEditorDescriptionLabel;

  /// Label above the private / public choice.
  ///
  /// In en, this message translates to:
  /// **'Who can see it'**
  String get readingListEditorVisibilityLabel;

  /// Visibility: only the owner sees the list.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get readingListEditorPrivate;

  /// Visibility: everyone can see the list.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get readingListEditorPublic;

  /// Error under an empty name.
  ///
  /// In en, this message translates to:
  /// **'Give your list a name.'**
  String get readingListEditorNameRequired;

  /// Error under a name or description that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String readingListEditorTooLong(int max);

  /// Error under the name when the server refused it: the user already has a list of that name.
  ///
  /// In en, this message translates to:
  /// **'You already have a list with this name. Please choose another.'**
  String get readingListEditorNameRefused;

  /// Error under the description when the server refused it.
  ///
  /// In en, this message translates to:
  /// **'This description was not accepted. Please change it.'**
  String get readingListEditorDescriptionRefused;

  /// Error on step 2 when no comic is picked.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one comic.'**
  String get readingListEditorComicsRequired;

  /// Error on step 2 when too many comics are picked.
  ///
  /// In en, this message translates to:
  /// **'Pick at most {max} comics.'**
  String readingListEditorComicsTooMany(int max);

  /// Error on step 2 when the server refused the comics.
  ///
  /// In en, this message translates to:
  /// **'These comics were not accepted. Please change your picks.'**
  String get readingListEditorComicsRefused;

  /// App bar title of step 2.
  ///
  /// In en, this message translates to:
  /// **'Pick comics'**
  String get readingListEditorComicsTitle;

  /// Placeholder and accessible name of the comic search field.
  ///
  /// In en, this message translates to:
  /// **'Search comics by title'**
  String get readingListEditorSearchLabel;

  /// Accessible name of the search field's clear button.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get readingListEditorSearchClear;

  /// How many comics are picked, above the picked chips.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No comics picked yet} =1{1 comic picked} other{{count} comics picked}}'**
  String readingListEditorPickedCount(int count);

  /// Shown when the search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No comic title starts with “{query}”.'**
  String readingListEditorNoResults(String query);

  /// Title when the comic search fails; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The comics could not be loaded'**
  String get readingListEditorSearchErrorTitle;

  /// Screen-reader label while the search runs.
  ///
  /// In en, this message translates to:
  /// **'Searching comics'**
  String get readingListEditorSearching;

  /// Accessible action of a search result that is not picked.
  ///
  /// In en, this message translates to:
  /// **'Add {title}'**
  String readingListEditorAddComic(String title);

  /// Accessible action of a picked search result or chip.
  ///
  /// In en, this message translates to:
  /// **'Remove {title}'**
  String readingListEditorRemoveComic(String title);

  /// App bar title of step 3.
  ///
  /// In en, this message translates to:
  /// **'Order and review'**
  String get readingListEditorReviewTitle;

  /// Shown in the review instead of an empty description.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get readingListEditorNoDescription;

  /// Heading above the picked comics in step 3.
  ///
  /// In en, this message translates to:
  /// **'Reading order'**
  String get readingListEditorOrderTitle;

  /// Line below the reading order heading.
  ///
  /// In en, this message translates to:
  /// **'Drag a comic, or use the arrows, to change the order.'**
  String get readingListEditorOrderHint;

  /// Moves a comic one place up in the reading order.
  ///
  /// In en, this message translates to:
  /// **'Move {title} up'**
  String readingListEditorMoveUp(String title);

  /// Moves a comic one place down in the reading order.
  ///
  /// In en, this message translates to:
  /// **'Move {title} down'**
  String readingListEditorMoveDown(String title);

  /// Shown in step 3 while the list is saved.
  ///
  /// In en, this message translates to:
  /// **'Saving the list'**
  String get readingListEditorSaving;

  /// Title of the inline error in step 3 when saving failed; the reason and Retry follow.
  ///
  /// In en, this message translates to:
  /// **'The list could not be saved'**
  String get readingListEditorSaveFailed;
}

class _ReadingListEditorL10nDelegate extends LocalizationsDelegate<ReadingListEditorL10n> {
  const _ReadingListEditorL10nDelegate();

  @override
  Future<ReadingListEditorL10n> load(Locale locale) {
    return SynchronousFuture<ReadingListEditorL10n>(lookupReadingListEditorL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_ReadingListEditorL10nDelegate old) => false;
}

ReadingListEditorL10n lookupReadingListEditorL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return ReadingListEditorL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return ReadingListEditorL10nDe();
    case 'en': return ReadingListEditorL10nEn();
  }

  throw FlutterError(
    'ReadingListEditorL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
