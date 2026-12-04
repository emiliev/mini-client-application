// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'help_center_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class HelpCenterL10nDe extends HelpCenterL10n {
  HelpCenterL10nDe([String locale = 'de']) : super(locale);

  @override
  String get helpCenterTitle => 'Hilfe';

  @override
  String get helpCenterFieldLabel => 'Hilfethemen suchen';

  @override
  String get helpCenterClearQuery => 'Suche löschen';

  @override
  String get helpCenterSortLabel => 'Sortieren nach';

  @override
  String get helpCenterSortTitleAscending => 'A–Z';

  @override
  String get helpCenterSortTitleDescending => 'Z–A';

  @override
  String get helpCenterSearching => 'Suche läuft';

  @override
  String get helpCenterEmptyTitle => 'Keine Hilfethemen gefunden';

  @override
  String helpCenterEmptyMessage(String query) {
    return 'Nichts beginnt mit „$query“. Prüfe die Schreibweise.';
  }

  @override
  String get helpCenterErrorTitle => 'Die Suche ist fehlgeschlagen';

  @override
  String get helpCenterLoadMoreFailed => 'Weitere Hilfethemen konnten nicht geladen werden.';

  @override
  String get helpCenterLoading => 'Hilfethemen werden geladen';

  @override
  String get helpCenterRecent => 'Letzte Suchen';

  @override
  String get helpCenterClearRecent => 'Löschen';

  @override
  String get helpCenterClearFailed => 'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.';

  @override
  String get helpCenterNoRecent => 'Suche Hilfethemen nach dem Anfang des Namens.';
}
