// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class EventsListL10nEn extends EventsListL10n {
  EventsListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get eventsListTitle => 'Events';

  @override
  String get eventsListLoading => 'Loading events';

  @override
  String get eventsListEmptyTitle => 'No events yet';

  @override
  String get eventsListEmptyMessage => 'New events will show up here.';

  @override
  String get eventsListErrorTitle => 'Events could not be loaded';

  @override
  String get eventsListLoadMoreFailed => 'Could not load more events.';

  @override
  String get eventsListPreviewOpenDetails => 'Open details';

  @override
  String eventsListShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: 'One event',
      zero: 'No events',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class EventsListL10nEnXa extends EventsListL10nEn {
  EventsListL10nEnXa(): super('en_XA');

  @override
  String get eventsListTitle => '[Éṽéñţš ~~~]';

  @override
  String get eventsListLoading => '[Ļóàðíñĝ éṽéñţš ~~~~~~]';

  @override
  String get eventsListEmptyTitle => '[Ñó éṽéñţš ýéţ ~~~~~~]';

  @override
  String get eventsListEmptyMessage => '[Ñéŵ éṽéñţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get eventsListErrorTitle => '[Éṽéñţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get eventsListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé éṽéñţš. ~~~~~~~~~~~]';

  @override
  String get eventsListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String eventsListShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éṽéñţš',
      one: 'Óñé éṽéñţ',
      zero: 'Ñó éṽéñţš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
