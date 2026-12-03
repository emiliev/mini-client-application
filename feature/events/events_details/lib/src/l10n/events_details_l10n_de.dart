// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class EventsDetailsL10nDe extends EventsDetailsL10n {
  EventsDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get eventsDetailsTitle => 'Ereignis';

  @override
  String get eventsDetailsLoading => 'Ereignis: wird geladen';

  @override
  String get eventsDetailsErrorTitle => 'Ereignis konnte nicht geladen werden';

  @override
  String get eventsDetailsNotFoundTitle => 'Ereignis nicht gefunden';

  @override
  String get eventsDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get eventsDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get eventsDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get eventsDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get eventsDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
