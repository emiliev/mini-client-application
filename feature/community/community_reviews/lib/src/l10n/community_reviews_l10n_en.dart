// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_reviews_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CommunityReviewsL10nEn extends CommunityReviewsL10n {
  CommunityReviewsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get communityReviewsTitle => 'Reviews';

  @override
  String get communityReviewsLoading => 'Loading reviews';

  @override
  String get communityReviewsEmptyTitle => 'No reviews yet';

  @override
  String get communityReviewsEmptyMessage => 'New reviews will show up here.';

  @override
  String get communityReviewsErrorTitle => 'Reviews could not be loaded';

  @override
  String get communityReviewsLoadMoreFailed => 'Could not load more reviews.';

  @override
  String get communityReviewsPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class CommunityReviewsL10nEnXa extends CommunityReviewsL10nEn {
  CommunityReviewsL10nEnXa(): super('en_XA');

  @override
  String get communityReviewsTitle => '[Réṽíéŵš ~~~]';

  @override
  String get communityReviewsLoading => '[Ļóàðíñĝ ŕéṽíéŵš ~~~~~~]';

  @override
  String get communityReviewsEmptyTitle => '[Ñó ŕéṽíéŵš ýéţ ~~~~~~]';

  @override
  String get communityReviewsEmptyMessage => '[Ñéŵ ŕéṽíéŵš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get communityReviewsErrorTitle => '[Réṽíéŵš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get communityReviewsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ŕéṽíéŵš. ~~~~~~~~~~~~]';

  @override
  String get communityReviewsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
