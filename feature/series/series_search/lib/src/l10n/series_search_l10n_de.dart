// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SeriesSearchL10nDe extends SeriesSearchL10n {
  SeriesSearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get seriesSearchTitle => 'Serien suchen';

  @override
  String get seriesSearchFieldLabel => 'Reihen suchen';

  @override
  String get seriesSearchClearQuery => 'Suche löschen';

  @override
  String get seriesSearchSortLabel => 'Sortieren nach';

  @override
  String get seriesSearchSortTitleAscending => 'A–Z';

  @override
  String get seriesSearchSortTitleDescending => 'Z–A';

  @override
  String get seriesSearchSearching => 'Suche läuft';

  @override
  String get seriesSearchEmptyTitle => 'Keine Reihen gefunden';

  @override
  String seriesSearchEmptyMessage(String query) {
    return 'Nichts beginnt mit „$query“. Prüfe die Schreibweise.';
  }

  @override
  String get seriesSearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get seriesSearchLoadMoreFailed => 'Weitere Reihen konnten nicht geladen werden.';

  @override
  String get seriesSearchLoading => 'Reihen werden geladen';

  @override
  String get seriesSearchRecent => 'Letzte Suchen';

  @override
  String get seriesSearchClearRecent => 'Löschen';

  @override
  String get seriesSearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get seriesSearchNoRecent => 'Suche Reihen nach dem Anfang des Namens.';
}
