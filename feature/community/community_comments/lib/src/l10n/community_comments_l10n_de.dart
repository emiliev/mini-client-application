// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_comments_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CommunityCommentsL10nDe extends CommunityCommentsL10n {
  CommunityCommentsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get communityCommentsTitle => 'Kommentare';

  @override
  String get communityCommentsLoading => 'Kommentare werden geladen';

  @override
  String get communityCommentsEmptyTitle => 'Noch keine Kommentare';

  @override
  String get communityCommentsEmptyMessage => 'Neue Kommentare erscheinen hier.';

  @override
  String get communityCommentsErrorTitle => 'Kommentare konnten nicht geladen werden';

  @override
  String get communityCommentsLoadMoreFailed => 'Weitere Kommentare konnten nicht geladen werden.';

  @override
  String get communityCommentsPreviewOpenDetails => 'Details öffnen';

  @override
  String communityCommentsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kommentare',
      one: '1 Kommentar',
      zero: 'Keine Kommentare',
    );
    return '$_temp0';
  }
}
