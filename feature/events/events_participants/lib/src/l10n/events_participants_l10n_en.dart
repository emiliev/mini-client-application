// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_participants_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class EventsParticipantsL10nEn extends EventsParticipantsL10n {
  EventsParticipantsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get eventsParticipantsTitle => 'Participants';

  @override
  String get eventsParticipantsLoading => 'Loading the event';

  @override
  String get eventsParticipantsErrorTitle => 'The event could not be loaded';

  @override
  String get eventsParticipantsNotFoundTitle => 'Event not found';

  @override
  String get eventsParticipantsNotFoundMessage => 'This event does not exist.';

  @override
  String get eventsParticipantsFavouriteAdd => 'Add to favourites';

  @override
  String get eventsParticipantsFavouriteRemove => 'Remove from favourites';

  @override
  String get eventsParticipantsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get eventsParticipantsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class EventsParticipantsL10nEnXa extends EventsParticipantsL10nEn {
  EventsParticipantsL10nEnXa(): super('en_XA');

  @override
  String get eventsParticipantsTitle => '[Pàŕţíçíþàñţš ~~~~~]';

  @override
  String get eventsParticipantsLoading => '[Ļóàðíñĝ ţĥé éṽéñţ ~~~~~~~]';

  @override
  String get eventsParticipantsErrorTitle => '[Ţĥé éṽéñţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get eventsParticipantsNotFoundTitle => '[Éṽéñţ ñóţ fóúñð ~~~~~~]';

  @override
  String get eventsParticipantsNotFoundMessage => '[Ţĥíš éṽéñţ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get eventsParticipantsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get eventsParticipantsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get eventsParticipantsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get eventsParticipantsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
