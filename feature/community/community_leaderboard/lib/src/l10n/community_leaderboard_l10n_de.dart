// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_leaderboard_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CommunityLeaderboardL10nDe extends CommunityLeaderboardL10n {
  CommunityLeaderboardL10nDe([String locale = 'de']) : super(locale);

  @override
  String get communityLeaderboardTitle => 'Bestenliste';

  @override
  String get communityLeaderboardLoading => 'Platzierungen werden geladen';

  @override
  String get communityLeaderboardEmptyTitle => 'Noch keine Platzierungen';

  @override
  String get communityLeaderboardEmptyMessage => 'Neue Platzierungen erscheinen hier.';

  @override
  String get communityLeaderboardErrorTitle => 'Platzierungen konnten nicht geladen werden';

  @override
  String get communityLeaderboardLoadMoreFailed => 'Weitere Platzierungen konnten nicht geladen werden.';

  @override
  String get communityLeaderboardPreviewOpenDetails => 'Details öffnen';

  @override
  String communityLeaderboardShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Platzierungen',
      one: '1 Platzierung',
      zero: 'Keine Platzierungen',
    );
    return '$_temp0';
  }
}
