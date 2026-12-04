// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_reviews_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CommunityReviewsL10nDe extends CommunityReviewsL10n {
  CommunityReviewsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get communityReviewsTitle => 'Rezensionen';

  @override
  String get communityReviewsLoading => 'Rezensionen werden geladen';

  @override
  String get communityReviewsEmptyTitle => 'Noch keine Rezensionen';

  @override
  String get communityReviewsEmptyMessage => 'Neue Rezensionen erscheinen hier.';

  @override
  String get communityReviewsErrorTitle => 'Rezensionen konnten nicht geladen werden';

  @override
  String get communityReviewsLoadMoreFailed => 'Weitere Rezensionen konnten nicht geladen werden.';

  @override
  String get communityReviewsPreviewOpenDetails => 'Details öffnen';
}
