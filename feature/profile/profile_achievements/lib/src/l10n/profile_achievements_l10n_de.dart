// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_achievements_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ProfileAchievementsL10nDe extends ProfileAchievementsL10n {
  ProfileAchievementsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get profileAchievementsTitle => 'Abzeichen';

  @override
  String get profileAchievementsLoading => 'Abzeichen werden geladen';

  @override
  String get profileAchievementsEmptyTitle => 'Noch keine Abzeichen';

  @override
  String get profileAchievementsEmptyMessage => 'Neue Abzeichen erscheinen hier.';

  @override
  String get profileAchievementsErrorTitle => 'Abzeichen konnten nicht geladen werden';

  @override
  String get profileAchievementsLoadMoreFailed => 'Weitere Abzeichen konnten nicht geladen werden.';

  @override
  String get profileAchievementsPreviewOpenDetails => 'Details öffnen';

  @override
  String profileAchievementsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abzeichen',
      one: '1 Abzeichen',
      zero: 'Keine Abzeichen',
    );
    return '$_temp0';
  }
}
