// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_leaderboard_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CommunityLeaderboardL10nEn extends CommunityLeaderboardL10n {
  CommunityLeaderboardL10nEn([String locale = 'en']) : super(locale);

  @override
  String get communityLeaderboardTitle => 'Leaderboard';

  @override
  String get communityLeaderboardLoading => 'Loading leaders';

  @override
  String get communityLeaderboardEmptyTitle => 'No leaders yet';

  @override
  String get communityLeaderboardEmptyMessage => 'New leaders will show up here.';

  @override
  String get communityLeaderboardErrorTitle => 'Leaders could not be loaded';

  @override
  String get communityLeaderboardLoadMoreFailed => 'Could not load more leaders.';

  @override
  String get communityLeaderboardPreviewOpenDetails => 'Open details';

  @override
  String communityLeaderboardShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leaders',
      one: 'One leader',
      zero: 'No leaders',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class CommunityLeaderboardL10nEnXa extends CommunityLeaderboardL10nEn {
  CommunityLeaderboardL10nEnXa(): super('en_XA');

  @override
  String get communityLeaderboardTitle => '[Ļéàðéŕƀóàŕð ~~~~~]';

  @override
  String get communityLeaderboardLoading => '[Ļóàðíñĝ ļéàðéŕš ~~~~~~]';

  @override
  String get communityLeaderboardEmptyTitle => '[Ñó ļéàðéŕš ýéţ ~~~~~~]';

  @override
  String get communityLeaderboardEmptyMessage => '[Ñéŵ ļéàðéŕš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get communityLeaderboardErrorTitle => '[Ļéàðéŕš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get communityLeaderboardLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ļéàðéŕš. ~~~~~~~~~~~~]';

  @override
  String get communityLeaderboardPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String communityLeaderboardShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ļéàðéŕš',
      one: 'Óñé ļéàðéŕ',
      zero: 'Ñó ļéàðéŕš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
