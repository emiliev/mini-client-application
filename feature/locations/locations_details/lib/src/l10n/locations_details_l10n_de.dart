// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'locations_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LocationsDetailsL10nDe extends LocationsDetailsL10n {
  LocationsDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get locationsDetailsTitle => 'Ort';

  @override
  String get locationsDetailsLoading => 'Ort: wird geladen';

  @override
  String get locationsDetailsErrorTitle => 'Ort konnte nicht geladen werden';

  @override
  String get locationsDetailsNotFoundTitle => 'Ort nicht gefunden';

  @override
  String get locationsDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get locationsDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get locationsDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get locationsDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get locationsDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
