// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_chronology_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class EventsChronologyL10nEn extends EventsChronologyL10n {
  EventsChronologyL10nEn([String locale = 'en']) : super(locale);

  @override
  String get eventsChronologyTitle => 'Chronology';

  @override
  String get eventsChronologyLoading => 'Loading events';

  @override
  String get eventsChronologyEmptyTitle => 'No events yet';

  @override
  String get eventsChronologyEmptyMessage => 'New events will show up here.';

  @override
  String get eventsChronologyErrorTitle => 'Events could not be loaded';

  @override
  String get eventsChronologyLoadMoreFailed => 'Could not load more events.';

  @override
  String get eventsChronologyPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class EventsChronologyL10nEnXa extends EventsChronologyL10nEn {
  EventsChronologyL10nEnXa(): super('en_XA');

  @override
  String get eventsChronologyTitle => '[Çĥŕóñóļóĝý ~~~~]';

  @override
  String get eventsChronologyLoading => '[Ļóàðíñĝ éṽéñţš ~~~~~~]';

  @override
  String get eventsChronologyEmptyTitle => '[Ñó éṽéñţš ýéţ ~~~~~~]';

  @override
  String get eventsChronologyEmptyMessage => '[Ñéŵ éṽéñţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get eventsChronologyErrorTitle => '[Éṽéñţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get eventsChronologyLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé éṽéñţš. ~~~~~~~~~~~]';

  @override
  String get eventsChronologyPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
