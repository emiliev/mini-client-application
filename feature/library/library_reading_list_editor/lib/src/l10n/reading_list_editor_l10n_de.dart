// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'reading_list_editor_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ReadingListEditorL10nDe extends ReadingListEditorL10n {
  ReadingListEditorL10nDe([String locale = 'de']) : super(locale);

  @override
  String get readingListEditorTitle => 'Leseliste';

  @override
  String get readingListEditorNewTitle => 'Neue Leseliste';

  @override
  String get readingListEditorEditTitle => 'Leseliste bearbeiten';

  @override
  String get readingListEditorLoading => 'Die Leseliste wird geladen';

  @override
  String get readingListEditorSignInTitle => 'Melde dich an, um fortzufahren';

  @override
  String get readingListEditorSignInMessage => 'Leselisten werden in deinem Konto gespeichert.';

  @override
  String get readingListEditorNotFoundTitle => 'Liste nicht gefunden';

  @override
  String get readingListEditorNotFoundMessage => 'Diese Leseliste gibt es nicht, oder sie gehört dir nicht.';

  @override
  String get readingListEditorLoadErrorTitle => 'Die Leseliste konnte nicht geladen werden';

  @override
  String get readingListEditorSessionEndedTitle => 'Du bist nicht mehr wie zuvor angemeldet';

  @override
  String get readingListEditorSessionEndedMessage => 'Das Konto hat sich während der Bearbeitung geändert, daher wurde nichts weiter gespeichert.';

  @override
  String readingListEditorStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get readingListEditorBack => 'Zurück';

  @override
  String get readingListEditorNext => 'Weiter';

  @override
  String get readingListEditorCreate => 'Liste erstellen';

  @override
  String get readingListEditorSave => 'Änderungen speichern';

  @override
  String get readingListEditorBlockedHint => 'Korrigiere die Felder oben, um fortzufahren';

  @override
  String get readingListEditorDetailsTitle => 'Details';

  @override
  String get readingListEditorDetailsHint => 'Gib deiner Liste einen Namen und wähle, wer sie sehen kann.';

  @override
  String get readingListEditorNameLabel => 'Name';

  @override
  String get readingListEditorDescriptionLabel => 'Beschreibung (optional)';

  @override
  String get readingListEditorVisibilityLabel => 'Wer sie sehen kann';

  @override
  String get readingListEditorPrivate => 'Privat';

  @override
  String get readingListEditorPublic => 'Öffentlich';

  @override
  String get readingListEditorNameRequired => 'Gib deiner Liste einen Namen.';

  @override
  String readingListEditorTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get readingListEditorNameRefused => 'Du hast schon eine Liste mit diesem Namen. Bitte wähle einen anderen.';

  @override
  String get readingListEditorDescriptionRefused => 'Diese Beschreibung wurde nicht angenommen. Bitte ändere sie.';

  @override
  String get readingListEditorComicsRequired => 'Wähle mindestens einen Comic aus.';

  @override
  String readingListEditorComicsTooMany(int max) {
    return 'Wähle höchstens $max Comics aus.';
  }

  @override
  String get readingListEditorComicsRefused => 'Diese Comics wurden nicht angenommen. Bitte ändere deine Auswahl.';

  @override
  String get readingListEditorComicsTitle => 'Comics auswählen';

  @override
  String get readingListEditorSearchLabel => 'Comics nach Titel suchen';

  @override
  String get readingListEditorSearchClear => 'Suche löschen';

  @override
  String readingListEditorPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Comics ausgewählt',
      one: '1 Comic ausgewählt',
      zero: 'Noch keine Comics ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String readingListEditorNoResults(String query) {
    return 'Kein Comictitel beginnt mit „$query“.';
  }

  @override
  String get readingListEditorSearchErrorTitle => 'Die Comics konnten nicht geladen werden';

  @override
  String get readingListEditorSearching => 'Comics werden gesucht';

  @override
  String readingListEditorAddComic(String title) {
    return '$title hinzufügen';
  }

  @override
  String readingListEditorRemoveComic(String title) {
    return '$title entfernen';
  }

  @override
  String get readingListEditorReviewTitle => 'Reihenfolge und Übersicht';

  @override
  String get readingListEditorNoDescription => 'Keine Beschreibung';

  @override
  String get readingListEditorOrderTitle => 'Lesereihenfolge';

  @override
  String get readingListEditorOrderHint => 'Ziehe einen Comic oder nutze die Pfeile, um die Reihenfolge zu ändern.';

  @override
  String readingListEditorMoveUp(String title) {
    return '$title nach oben';
  }

  @override
  String readingListEditorMoveDown(String title) {
    return '$title nach unten';
  }

  @override
  String get readingListEditorSaving => 'Die Liste wird gespeichert';

  @override
  String get readingListEditorSaveFailed => 'Die Liste konnte nicht gespeichert werden';
}
