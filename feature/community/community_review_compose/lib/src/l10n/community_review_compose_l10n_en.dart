// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_review_compose_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CommunityReviewComposeL10nEn extends CommunityReviewComposeL10n {
  CommunityReviewComposeL10nEn([String locale = 'en']) : super(locale);

  @override
  String get communityReviewComposeTitle => 'Write a review';

  @override
  String communityReviewComposeStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get communityReviewComposeBack => 'Back';

  @override
  String get communityReviewComposeNext => 'Next';

  @override
  String get communityReviewComposeCreate => 'Send review';

  @override
  String get communityReviewComposeBlockedHint => 'Fill in the form to continue.';

  @override
  String get communityReviewComposeSessionEndedTitle => 'You are no longer signed in as before';

  @override
  String get communityReviewComposeSessionEndedMessage => 'The account changed, so nothing more was saved.';

  @override
  String get communityReviewComposeSaving => 'Saving the review';

  @override
  String get communityReviewComposeHeadlineLabel => 'Headline';

  @override
  String get communityReviewComposeHeadlineRequired => 'Enter a headline.';

  @override
  String communityReviewComposeHeadlineTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get communityReviewComposeHeadlineRefused => 'This headline was not accepted.';

  @override
  String get communityReviewComposeBodyLabel => 'Review';

  @override
  String get communityReviewComposeBodyRequired => 'Enter a review.';

  @override
  String communityReviewComposeBodyTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get communityReviewComposeBodyRefused => 'This review was not accepted.';
}

/// The translations for English (`en_XA`).
class CommunityReviewComposeL10nEnXa extends CommunityReviewComposeL10nEn {
  CommunityReviewComposeL10nEnXa(): super('en_XA');

  @override
  String get communityReviewComposeTitle => '[Wŕíţé à ŕéṽíéŵ ~~~~~~]';

  @override
  String communityReviewComposeStep(int step, int total) {
    return '[Šţéþ $step óf $total ~~~~~~~~~]';
  }

  @override
  String get communityReviewComposeBack => '[Bàçķ ~~]';

  @override
  String get communityReviewComposeNext => '[Ñéẋţ ~~]';

  @override
  String get communityReviewComposeCreate => '[Šéñð ŕéṽíéŵ ~~~~~]';

  @override
  String get communityReviewComposeBlockedHint => '[Fíļļ íñ ţĥé fóŕɱ ţó çóñţíñúé. ~~~~~~~~~~~~]';

  @override
  String get communityReviewComposeSessionEndedTitle => '[Ýóú àŕé ñó ļóñĝéŕ šíĝñéð íñ àš ƀéfóŕé ~~~~~~~~~~~~~~~]';

  @override
  String get communityReviewComposeSessionEndedMessage => '[Ţĥé àççóúñţ çĥàñĝéð, šó ñóţĥíñĝ ɱóŕé ŵàš šàṽéð. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get communityReviewComposeSaving => '[Šàṽíñĝ ţĥé ŕéṽíéŵ ~~~~~~~]';

  @override
  String get communityReviewComposeHeadlineLabel => '[Ĥéàðļíñé ~~~~]';

  @override
  String get communityReviewComposeHeadlineRequired => '[Éñţéŕ à ĥéàðļíñé. ~~~~~~~]';

  @override
  String communityReviewComposeHeadlineTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get communityReviewComposeHeadlineRefused => '[Ţĥíš ĥéàðļíñé ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~~]';

  @override
  String get communityReviewComposeBodyLabel => '[Réṽíéŵ ~~~]';

  @override
  String get communityReviewComposeBodyRequired => '[Éñţéŕ à ŕéṽíéŵ. ~~~~~~]';

  @override
  String communityReviewComposeBodyTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get communityReviewComposeBodyRefused => '[Ţĥíš ŕéṽíéŵ ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~]';
}
