// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class EventsSearchL10nEn extends EventsSearchL10n {
  EventsSearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get eventsSearchTitle => 'Search events';

  @override
  String get eventsSearchFieldLabel => 'Search events by name';

  @override
  String get eventsSearchClearQuery => 'Clear search';

  @override
  String get eventsSearchSortLabel => 'Sort by';

  @override
  String get eventsSearchSortNameAscending => 'Name A–Z';

  @override
  String get eventsSearchSortNameDescending => 'Name Z–A';

  @override
  String get eventsSearchSearching => 'Searching';

  @override
  String get eventsSearchEmptyTitle => 'No events found';

  @override
  String eventsSearchEmptyMessage(String query) {
    return 'No event’s name starts with “$query”. Check the spelling.';
  }

  @override
  String get eventsSearchErrorTitle => 'The search failed';

  @override
  String get eventsSearchLoadMoreFailed => 'Could not load more events.';

  @override
  String get eventsSearchLoading => 'Loading events';

  @override
  String get eventsSearchRecent => 'Recent searches';

  @override
  String get eventsSearchClearRecent => 'Clear';

  @override
  String get eventsSearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get eventsSearchNoRecent => 'Search for events by the start of their name.';
}

/// The translations for English (`en_XA`).
class EventsSearchL10nEnXa extends EventsSearchL10nEn {
  EventsSearchL10nEnXa(): super('en_XA');

  @override
  String get eventsSearchTitle => '[Šéàŕçĥ éṽéñţš ~~~~~~]';

  @override
  String get eventsSearchFieldLabel => '[Šéàŕçĥ éṽéñţš ƀý ñàɱé ~~~~~~~~~]';

  @override
  String get eventsSearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get eventsSearchSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get eventsSearchSortNameAscending => '[Ñàɱé À–Ž ~~~~]';

  @override
  String get eventsSearchSortNameDescending => '[Ñàɱé Ž–À ~~~~]';

  @override
  String get eventsSearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get eventsSearchEmptyTitle => '[Ñó éṽéñţš fóúñð ~~~~~~]';

  @override
  String eventsSearchEmptyMessage(String query) {
    return '[Ñó éṽéñţ’š ñàɱé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ. ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get eventsSearchErrorTitle => '[Ţĥé šéàŕçĥ fàíļéð ~~~~~~~]';

  @override
  String get eventsSearchLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé éṽéñţš. ~~~~~~~~~~~]';

  @override
  String get eventsSearchLoading => '[Ļóàðíñĝ éṽéñţš ~~~~~~]';

  @override
  String get eventsSearchRecent => '[Réçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get eventsSearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get eventsSearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Pļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get eventsSearchNoRecent => '[Šéàŕçĥ fóŕ éṽéñţš ƀý ţĥé šţàŕţ óf ţĥéíŕ ñàɱé. ~~~~~~~~~~~~~~~~~~]';
}
