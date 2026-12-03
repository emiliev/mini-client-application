// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SeriesDetailsL10nDe extends SeriesDetailsL10n {
  SeriesDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get seriesDetailsTitle => 'Serie';

  @override
  String get seriesDetailsLoading => 'Reihe: wird geladen';

  @override
  String get seriesDetailsErrorTitle => 'Reihe konnte nicht geladen werden';

  @override
  String get seriesDetailsNotFoundTitle => 'Reihe nicht gefunden';

  @override
  String get seriesDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get seriesDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get seriesDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get seriesDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get seriesDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
