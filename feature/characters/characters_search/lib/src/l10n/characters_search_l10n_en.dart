// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CharactersSearchL10nEn extends CharactersSearchL10n {
  CharactersSearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get charactersSearchTitle => 'Search';

  @override
  String get charactersSearchFieldLabel => 'Search characters by name';

  @override
  String get charactersSearchClearQuery => 'Clear search';

  @override
  String get charactersSearchSortLabel => 'Sort by';

  @override
  String get charactersSearchTeamLabel => 'Team';

  @override
  String get charactersSearchSortNameAscending => 'Name A–Z';

  @override
  String get charactersSearchSortNameDescending => 'Name Z–A';

  @override
  String get charactersSearchSortNewest => 'Recently updated';

  @override
  String get charactersSearchSortOldest => 'Least recently updated';

  @override
  String get charactersSearchSearching => 'Searching';

  @override
  String get charactersSearchEmptyTitle => 'No characters found';

  @override
  String charactersSearchEmptyMessage(String query) {
    return 'No character’s name starts with “$query”. Check the spelling or try another name.';
  }

  @override
  String charactersSearchEmptyTeamMessage(String query, String team) {
    return 'No character of $team has a name that starts with “$query”. Try another team or name.';
  }

  @override
  String get charactersSearchErrorTitle => 'The search failed';

  @override
  String get charactersSearchLoadMoreFailed => 'Could not load more characters.';

  @override
  String get charactersSearchLoading => 'Loading characters';

  @override
  String get charactersSearchRecent => 'Recent searches';

  @override
  String get charactersSearchClearRecent => 'Clear';

  @override
  String get charactersSearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get charactersSearchNoRecent => 'Search for characters by the start of their name.';
}

/// The translations for English (`en_XA`).
class CharactersSearchL10nEnXa extends CharactersSearchL10nEn {
  CharactersSearchL10nEnXa(): super('en_XA');

  @override
  String get charactersSearchTitle => '[Šéàŕçĥ ~~]';

  @override
  String get charactersSearchFieldLabel => '[Šéàŕçĥ çĥàŕàçţéŕš ƀý ñàɱé ~~~~~~~~~~]';

  @override
  String get charactersSearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get charactersSearchSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get charactersSearchTeamLabel => '[Ţéàɱ ~~]';

  @override
  String get charactersSearchSortNameAscending => '[Ñàɱé À–Ž ~~~]';

  @override
  String get charactersSearchSortNameDescending => '[Ñàɱé Ž–À ~~~]';

  @override
  String get charactersSearchSortNewest => '[Ŕéçéñţļý úþðàţéð ~~~~~~]';

  @override
  String get charactersSearchSortOldest => '[Ļéàšţ ŕéçéñţļý úþðàţéð ~~~~~~~~~]';

  @override
  String get charactersSearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get charactersSearchEmptyTitle => '[Ñó çĥàŕàçţéŕš ƒóúñð ~~~~~~~~]';

  @override
  String charactersSearchEmptyMessage(String query) {
    return '[Ñó çĥàŕàçţéŕ’š ñàɱé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ óŕ ţŕý àñóţĥéŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String charactersSearchEmptyTeamMessage(String query, String team) {
    return '[Ñó çĥàŕàçţéŕ óƒ $team ĥàš à ñàɱé ţĥàţ šţàŕţš ŵíţĥ “$query”. Ţŕý àñóţĥéŕ ţéàɱ óŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get charactersSearchErrorTitle => '[Ţĥé šéàŕçĥ ƒàíļéð ~~~~~~~]';

  @override
  String get charactersSearchLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé çĥàŕàçţéŕš. ~~~~~~~~~~~~]';

  @override
  String get charactersSearchLoading => '[Ļóàðíñĝ çĥàŕàçţéŕš ~~~~~~~]';

  @override
  String get charactersSearchRecent => '[Ŕéçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get charactersSearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get charactersSearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Þļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get charactersSearchNoRecent => '[Šéàŕçĥ ƒóŕ çĥàŕàçţéŕš ƀý ţĥé šţàŕţ óƒ ţĥéíŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~~]';
}
