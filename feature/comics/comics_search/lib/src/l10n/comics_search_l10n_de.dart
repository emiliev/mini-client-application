// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsSearchL10nDe extends ComicsSearchL10n {
  ComicsSearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsSearchTitle => 'Comics suchen';

  @override
  String get comicsSearchFieldLabel => 'Ausgaben suchen';

  @override
  String get comicsSearchClearQuery => 'Suche löschen';

  @override
  String get comicsSearchSortLabel => 'Sortieren nach';

  @override
  String get comicsSearchSortTitleAscending => 'A–Z';

  @override
  String get comicsSearchSortTitleDescending => 'Z–A';

  @override
  String get comicsSearchSearching => 'Suche läuft';

  @override
  String get comicsSearchEmptyTitle => 'Keine Ausgaben gefunden';

  @override
  String comicsSearchEmptyMessage(String query) {
    return 'Nichts beginnt mit „$query“. Prüfe die Schreibweise.';
  }

  @override
  String get comicsSearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get comicsSearchLoadMoreFailed => 'Weitere Ausgaben konnten nicht geladen werden.';

  @override
  String get comicsSearchLoading => 'Ausgaben werden geladen';

  @override
  String get comicsSearchRecent => 'Letzte Suchen';

  @override
  String get comicsSearchClearRecent => 'Löschen';

  @override
  String get comicsSearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get comicsSearchNoRecent => 'Suche Ausgaben nach dem Anfang des Namens.';
}
