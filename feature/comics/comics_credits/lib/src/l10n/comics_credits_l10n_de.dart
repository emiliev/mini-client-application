// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_credits_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsCreditsL10nDe extends ComicsCreditsL10n {
  ComicsCreditsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsCreditsTitle => 'Mitwirkende';

  @override
  String get comicsCreditsLoading => 'Ausgabe: wird geladen';

  @override
  String get comicsCreditsErrorTitle => 'Ausgabe konnte nicht geladen werden';

  @override
  String get comicsCreditsNotFoundTitle => 'Ausgabe nicht gefunden';

  @override
  String get comicsCreditsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get comicsCreditsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get comicsCreditsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get comicsCreditsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get comicsCreditsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
