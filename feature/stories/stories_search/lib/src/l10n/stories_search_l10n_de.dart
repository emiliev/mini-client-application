// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoriesSearchL10nDe extends StoriesSearchL10n {
  StoriesSearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storiesSearchTitle => 'Geschichten suchen';

  @override
  String get storiesSearchFieldLabel => 'Geschichten suchen';

  @override
  String get storiesSearchClearQuery => 'Suche löschen';

  @override
  String get storiesSearchSortLabel => 'Sortieren nach';

  @override
  String get storiesSearchSortTitleAscending => 'A–Z';

  @override
  String get storiesSearchSortTitleDescending => 'Z–A';

  @override
  String get storiesSearchSearching => 'Suche läuft';

  @override
  String get storiesSearchEmptyTitle => 'Keine Geschichten gefunden';

  @override
  String storiesSearchEmptyMessage(String query) {
    return 'Nichts beginnt mit „$query“. Prüfe die Schreibweise.';
  }

  @override
  String get storiesSearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get storiesSearchLoadMoreFailed => 'Weitere Geschichten konnten nicht geladen werden.';

  @override
  String get storiesSearchLoading => 'Geschichten werden geladen';

  @override
  String get storiesSearchRecent => 'Letzte Suchen';

  @override
  String get storiesSearchClearRecent => 'Löschen';

  @override
  String get storiesSearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get storiesSearchNoRecent => 'Suche Geschichten nach dem Anfang des Namens.';
}
