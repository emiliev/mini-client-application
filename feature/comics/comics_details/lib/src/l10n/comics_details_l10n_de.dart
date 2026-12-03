// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsDetailsL10nDe extends ComicsDetailsL10n {
  ComicsDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsDetailsTitle => 'Comic';

  @override
  String get comicsDetailsLoading => 'Comic wird geladen';

  @override
  String get comicsDetailsErrorTitle => 'Das Comic konnte nicht geladen werden';

  @override
  String get comicsDetailsNotFoundTitle => 'Comic nicht gefunden';

  @override
  String get comicsDetailsNotFoundMessage => 'Dieses Comic gibt es nicht oder nicht mehr.';

  @override
  String comicsDetailsIssue(int number) {
    return 'Ausgabe #$number';
  }

  @override
  String comicsDetailsCoverLabel(String title) {
    return 'Cover von $title';
  }

  @override
  String get comicsDetailsSynopsis => 'Inhalt';

  @override
  String get comicsDetailsFacts => 'Angaben';

  @override
  String get comicsDetailsFactIssue => 'Ausgabe';

  @override
  String comicsDetailsFactIssueValue(int number) {
    return '#$number';
  }

  @override
  String get comicsDetailsFactPrice => 'Preis';

  @override
  String get comicsDetailsFactPages => 'Seiten';

  @override
  String get comicsDetailsFactReleased => 'Erschienen';

  @override
  String get comicsDetailsCreators => 'Mitwirkende';

  @override
  String get comicsDetailsCharacters => 'Figuren';

  @override
  String get comicsDetailsRoleWriter => 'Autor';

  @override
  String get comicsDetailsRolePenciller => 'Zeichner';

  @override
  String get comicsDetailsRoleInker => 'Tuscher';

  @override
  String get comicsDetailsRoleColorist => 'Kolorist';

  @override
  String get comicsDetailsRoleLetterer => 'Letterer';

  @override
  String get comicsDetailsRoleCoverArtist => 'Coverzeichner';

  @override
  String get comicsDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get comicsDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get comicsDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get comicsDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
