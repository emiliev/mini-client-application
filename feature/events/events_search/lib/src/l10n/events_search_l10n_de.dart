// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class EventsSearchL10nDe extends EventsSearchL10n {
  EventsSearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get eventsSearchTitle => 'Ereignisse suchen';

  @override
  String get eventsSearchFieldLabel => 'Ereignisse suchen';

  @override
  String get eventsSearchClearQuery => 'Suche löschen';

  @override
  String get eventsSearchSortLabel => 'Sortieren nach';

  @override
  String get eventsSearchSortNameAscending => 'A–Z';

  @override
  String get eventsSearchSortNameDescending => 'Z–A';

  @override
  String get eventsSearchSearching => 'Suche läuft';

  @override
  String get eventsSearchEmptyTitle => 'Keine Ereignisse gefunden';

  @override
  String eventsSearchEmptyMessage(String query) {
    return 'Nichts beginnt mit „$query“. Prüfe die Schreibweise.';
  }

  @override
  String get eventsSearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get eventsSearchLoadMoreFailed => 'Weitere Ereignisse konnten nicht geladen werden.';

  @override
  String get eventsSearchLoading => 'Ereignisse werden geladen';

  @override
  String get eventsSearchRecent => 'Letzte Suchen';

  @override
  String get eventsSearchClearRecent => 'Löschen';

  @override
  String get eventsSearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get eventsSearchNoRecent => 'Suche Ereignisse nach dem Anfang des Namens.';
}
