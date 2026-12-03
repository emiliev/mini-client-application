// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_participants_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class EventsParticipantsL10nDe extends EventsParticipantsL10n {
  EventsParticipantsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get eventsParticipantsTitle => 'Beteiligte';

  @override
  String get eventsParticipantsLoading => 'Ereignis: wird geladen';

  @override
  String get eventsParticipantsErrorTitle => 'Ereignis konnte nicht geladen werden';

  @override
  String get eventsParticipantsNotFoundTitle => 'Ereignis nicht gefunden';

  @override
  String get eventsParticipantsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get eventsParticipantsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get eventsParticipantsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get eventsParticipantsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get eventsParticipantsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
