// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CreatorsSearchL10nDe extends CreatorsSearchL10n {
  CreatorsSearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get creatorsSearchTitle => 'Kreative suchen';

  @override
  String get creatorsSearchFieldLabel => 'Kreative suchen';

  @override
  String get creatorsSearchClearQuery => 'Suche löschen';

  @override
  String get creatorsSearchSortLabel => 'Sortieren nach';

  @override
  String get creatorsSearchSortNameAscending => 'A–Z';

  @override
  String get creatorsSearchSortNameDescending => 'Z–A';

  @override
  String get creatorsSearchSearching => 'Suche läuft';

  @override
  String get creatorsSearchEmptyTitle => 'Keine Kreative gefunden';

  @override
  String creatorsSearchEmptyMessage(String query) {
    return 'Nichts beginnt mit „$query“. Prüfe die Schreibweise.';
  }

  @override
  String get creatorsSearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get creatorsSearchLoadMoreFailed => 'Weitere Kreative konnten nicht geladen werden.';

  @override
  String get creatorsSearchLoading => 'Kreative werden geladen';

  @override
  String get creatorsSearchRecent => 'Letzte Suchen';

  @override
  String get creatorsSearchClearRecent => 'Löschen';

  @override
  String get creatorsSearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get creatorsSearchNoRecent => 'Suche Kreative nach dem Anfang des Namens.';
}
