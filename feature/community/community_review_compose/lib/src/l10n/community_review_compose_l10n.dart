import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'community_review_compose_l10n_de.dart';
import 'community_review_compose_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CommunityReviewComposeL10n
/// returned by `CommunityReviewComposeL10n.of(context)`.
///
/// Applications need to include `CommunityReviewComposeL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/community_review_compose_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CommunityReviewComposeL10n.localizationsDelegates,
///   supportedLocales: CommunityReviewComposeL10n.supportedLocales,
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
/// be consistent with the languages listed in the CommunityReviewComposeL10n.supportedLocales
/// property.
abstract class CommunityReviewComposeL10n {
  CommunityReviewComposeL10n(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CommunityReviewComposeL10n of(BuildContext context) {
    return Localizations.of<CommunityReviewComposeL10n>(context, CommunityReviewComposeL10n)!;
  }

  static const LocalizationsDelegate<CommunityReviewComposeL10n> delegate = _CommunityReviewComposeL10nDelegate();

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

  /// App bar title of the form.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get communityReviewComposeTitle;

  /// The step indicator.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String communityReviewComposeStep(int step, int total);

  /// The Back button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get communityReviewComposeBack;

  /// The Next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get communityReviewComposeNext;

  /// The submit button.
  ///
  /// In en, this message translates to:
  /// **'Send review'**
  String get communityReviewComposeCreate;

  /// Why the submit button is off.
  ///
  /// In en, this message translates to:
  /// **'Fill in the form to continue.'**
  String get communityReviewComposeBlockedHint;

  /// Title when the session ended while the form was open.
  ///
  /// In en, this message translates to:
  /// **'You are no longer signed in as before'**
  String get communityReviewComposeSessionEndedTitle;

  /// Message below the session-ended title.
  ///
  /// In en, this message translates to:
  /// **'The account changed, so nothing more was saved.'**
  String get communityReviewComposeSessionEndedMessage;

  /// Screen-reader label while the save runs.
  ///
  /// In en, this message translates to:
  /// **'Saving the review'**
  String get communityReviewComposeSaving;

  /// Label of the headline field.
  ///
  /// In en, this message translates to:
  /// **'Headline'**
  String get communityReviewComposeHeadlineLabel;

  /// Error under an empty headline.
  ///
  /// In en, this message translates to:
  /// **'Enter a headline.'**
  String get communityReviewComposeHeadlineRequired;

  /// Error under a headline that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String communityReviewComposeHeadlineTooLong(int max);

  /// Error under a headline the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This headline was not accepted.'**
  String get communityReviewComposeHeadlineRefused;

  /// Label of the review field.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get communityReviewComposeBodyLabel;

  /// Error under an empty review.
  ///
  /// In en, this message translates to:
  /// **'Enter a review.'**
  String get communityReviewComposeBodyRequired;

  /// Error under a review that is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String communityReviewComposeBodyTooLong(int max);

  /// Error under a review the backend refused.
  ///
  /// In en, this message translates to:
  /// **'This review was not accepted.'**
  String get communityReviewComposeBodyRefused;
}

class _CommunityReviewComposeL10nDelegate extends LocalizationsDelegate<CommunityReviewComposeL10n> {
  const _CommunityReviewComposeL10nDelegate();

  @override
  Future<CommunityReviewComposeL10n> load(Locale locale) {
    return SynchronousFuture<CommunityReviewComposeL10n>(lookupCommunityReviewComposeL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CommunityReviewComposeL10nDelegate old) => false;
}

CommunityReviewComposeL10n lookupCommunityReviewComposeL10n(Locale locale) {

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en': {
  switch (locale.countryCode) {
    case 'XA': return CommunityReviewComposeL10nEnXa();
   }
  break;
   }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return CommunityReviewComposeL10nDe();
    case 'en': return CommunityReviewComposeL10nEn();
  }

  throw FlutterError(
    'CommunityReviewComposeL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
