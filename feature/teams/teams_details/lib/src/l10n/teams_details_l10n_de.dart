// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class TeamsDetailsL10nDe extends TeamsDetailsL10n {
  TeamsDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get teamsDetailsTitle => 'Team';

  @override
  String get teamsDetailsLoading => 'Team: wird geladen';

  @override
  String get teamsDetailsErrorTitle => 'Team konnte nicht geladen werden';

  @override
  String get teamsDetailsNotFoundTitle => 'Team nicht gefunden';

  @override
  String get teamsDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get teamsDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get teamsDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get teamsDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get teamsDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
