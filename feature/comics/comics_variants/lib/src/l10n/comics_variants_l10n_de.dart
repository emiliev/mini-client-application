// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_variants_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsVariantsL10nDe extends ComicsVariantsL10n {
  ComicsVariantsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsVariantsTitle => 'Varianten';

  @override
  String get comicsVariantsLoading => 'Ausgabe: wird geladen';

  @override
  String get comicsVariantsErrorTitle => 'Ausgabe konnte nicht geladen werden';

  @override
  String get comicsVariantsNotFoundTitle => 'Ausgabe nicht gefunden';

  @override
  String get comicsVariantsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get comicsVariantsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get comicsVariantsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get comicsVariantsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get comicsVariantsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
