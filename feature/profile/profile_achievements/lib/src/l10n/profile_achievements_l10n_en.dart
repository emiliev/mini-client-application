// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_achievements_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ProfileAchievementsL10nEn extends ProfileAchievementsL10n {
  ProfileAchievementsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get profileAchievementsTitle => 'Achievements';

  @override
  String get profileAchievementsLoading => 'Loading achievements';

  @override
  String get profileAchievementsEmptyTitle => 'No achievements yet';

  @override
  String get profileAchievementsEmptyMessage => 'New achievements will show up here.';

  @override
  String get profileAchievementsErrorTitle => 'Achievements could not be loaded';

  @override
  String get profileAchievementsLoadMoreFailed => 'Could not load more achievements.';

  @override
  String get profileAchievementsPreviewOpenDetails => 'Open details';

  @override
  String profileAchievementsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count achievements',
      one: 'One achievement',
      zero: 'No achievements',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class ProfileAchievementsL10nEnXa extends ProfileAchievementsL10nEn {
  ProfileAchievementsL10nEnXa(): super('en_XA');

  @override
  String get profileAchievementsTitle => '[Àçĥíéṽéɱéñţš ~~~~~]';

  @override
  String get profileAchievementsLoading => '[Ļóàðíñĝ àçĥíéṽéɱéñţš ~~~~~~~~]';

  @override
  String get profileAchievementsEmptyTitle => '[Ñó àçĥíéṽéɱéñţš ýéţ ~~~~~~~~]';

  @override
  String get profileAchievementsEmptyMessage => '[Ñéŵ àçĥíéṽéɱéñţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~~]';

  @override
  String get profileAchievementsErrorTitle => '[Àçĥíéṽéɱéñţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get profileAchievementsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé àçĥíéṽéɱéñţš. ~~~~~~~~~~~~~~]';

  @override
  String get profileAchievementsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String profileAchievementsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àçĥíéṽéɱéñţš',
      one: 'Óñé àçĥíéṽéɱéñţ',
      zero: 'Ñó àçĥíéṽéɱéñţš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
