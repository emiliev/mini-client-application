// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class EventsDetailsL10nEn extends EventsDetailsL10n {
  EventsDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get eventsDetailsTitle => 'Event';

  @override
  String get eventsDetailsLoading => 'Loading the event';

  @override
  String get eventsDetailsErrorTitle => 'The event could not be loaded';

  @override
  String get eventsDetailsNotFoundTitle => 'Event not found';

  @override
  String get eventsDetailsNotFoundMessage => 'This event does not exist.';

  @override
  String get eventsDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get eventsDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get eventsDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get eventsDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class EventsDetailsL10nEnXa extends EventsDetailsL10nEn {
  EventsDetailsL10nEnXa(): super('en_XA');

  @override
  String get eventsDetailsTitle => '[Éṽéñţ ~~]';

  @override
  String get eventsDetailsLoading => '[Ļóàðíñĝ ţĥé éṽéñţ ~~~~~~~]';

  @override
  String get eventsDetailsErrorTitle => '[Ţĥé éṽéñţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get eventsDetailsNotFoundTitle => '[Éṽéñţ ñóţ fóúñð ~~~~~~]';

  @override
  String get eventsDetailsNotFoundMessage => '[Ţĥíš éṽéñţ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get eventsDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get eventsDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get eventsDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get eventsDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
