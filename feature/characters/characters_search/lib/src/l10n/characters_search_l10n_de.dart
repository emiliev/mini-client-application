// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CharactersSearchL10nDe extends CharactersSearchL10n {
  CharactersSearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get charactersSearchTitle => 'Suche';

  @override
  String get charactersSearchFieldLabel => 'Figuren nach Namen suchen';

  @override
  String get charactersSearchClearQuery => 'Suche löschen';

  @override
  String get charactersSearchSortLabel => 'Sortieren nach';

  @override
  String get charactersSearchTeamLabel => 'Team';

  @override
  String get charactersSearchSortNameAscending => 'Name A–Z';

  @override
  String get charactersSearchSortNameDescending => 'Name Z–A';

  @override
  String get charactersSearchSortNewest => 'Zuletzt aktualisiert';

  @override
  String get charactersSearchSortOldest => 'Am längsten nicht aktualisiert';

  @override
  String get charactersSearchSearching => 'Suche läuft';

  @override
  String get charactersSearchEmptyTitle => 'Keine Figuren gefunden';

  @override
  String charactersSearchEmptyMessage(String query) {
    return 'Kein Name einer Figur beginnt mit „$query“. Prüfe die Schreibweise oder versuche einen anderen Namen.';
  }

  @override
  String charactersSearchEmptyTeamMessage(String query, String team) {
    return 'Keine Figur von $team hat einen Namen, der mit „$query“ beginnt. Versuche ein anderes Team oder einen anderen Namen.';
  }

  @override
  String get charactersSearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get charactersSearchLoadMoreFailed => 'Weitere Figuren konnten nicht geladen werden.';

  @override
  String get charactersSearchLoading => 'Figuren werden geladen';

  @override
  String get charactersSearchRecent => 'Letzte Suchen';

  @override
  String get charactersSearchClearRecent => 'Löschen';

  @override
  String get charactersSearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get charactersSearchNoRecent => 'Suche Figuren nach dem Anfang ihres Namens.';
}
