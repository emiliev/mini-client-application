// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_roster_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class TeamsRosterL10nDe extends TeamsRosterL10n {
  TeamsRosterL10nDe([String locale = 'de']) : super(locale);

  @override
  String get teamsRosterTitle => 'Kader';

  @override
  String get teamsRosterLoading => 'Team: wird geladen';

  @override
  String get teamsRosterErrorTitle => 'Team konnte nicht geladen werden';

  @override
  String get teamsRosterNotFoundTitle => 'Team nicht gefunden';

  @override
  String get teamsRosterNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get teamsRosterFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get teamsRosterFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get teamsRosterFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get teamsRosterFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
