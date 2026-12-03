// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DiscoverySearchL10nDe extends DiscoverySearchL10n {
  DiscoverySearchL10nDe([String locale = 'de']) : super(locale);

  @override
  String get discoverySearchTitle => 'Suche';

  @override
  String get discoverySearchFieldLabel => 'Figuren und Comics suchen';

  @override
  String get discoverySearchClearQuery => 'Suche löschen';

  @override
  String get discoverySearchFilterAll => 'Alle';

  @override
  String get discoverySearchCharacters => 'Figuren';

  @override
  String get discoverySearchComics => 'Comics';

  @override
  String discoverySearchCharactersSection(int count) {
    return 'Figuren ($count)';
  }

  @override
  String discoverySearchComicsSection(int count) {
    return 'Comics ($count)';
  }

  @override
  String discoverySearchShowMore(int shown) {
    return '$shown zeigen';
  }

  @override
  String discoverySearchShowing(int shown, int total) {
    return '$shown von $total angezeigt';
  }

  @override
  String get discoverySearchSearching => 'Suche läuft';

  @override
  String get discoverySearchEmptyTitle => 'Keine Treffer';

  @override
  String discoverySearchEmptyMessage(String query) {
    return 'Nichts passt zu „$query“. Prüfe die Schreibweise oder versuche einen anderen Namen.';
  }

  @override
  String discoverySearchNoCharacters(String query) {
    return 'Keine Figuren passen zu „$query“.';
  }

  @override
  String discoverySearchNoComics(String query) {
    return 'Keine Comics passen zu „$query“.';
  }

  @override
  String get discoverySearchErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get discoverySearchRecent => 'Letzte Suchen';

  @override
  String get discoverySearchClearRecent => 'Löschen';

  @override
  String get discoverySearchClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get discoverySearchNoRecent => 'Suche Figuren und Comics nach ihrem Namen.';
}
