// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_cast_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsCastL10nDe extends ComicsCastL10n {
  ComicsCastL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsCastTitle => 'Besetzung';

  @override
  String get comicsCastLoading => 'Ausgabe: wird geladen';

  @override
  String get comicsCastErrorTitle => 'Ausgabe konnte nicht geladen werden';

  @override
  String get comicsCastNotFoundTitle => 'Ausgabe nicht gefunden';

  @override
  String get comicsCastNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get comicsCastFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get comicsCastFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get comicsCastFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get comicsCastFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
