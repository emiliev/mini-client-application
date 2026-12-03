// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CreatorsSearchL10nEn extends CreatorsSearchL10n {
  CreatorsSearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get creatorsSearchTitle => 'Search creators';

  @override
  String get creatorsSearchFieldLabel => 'Search creators by name';

  @override
  String get creatorsSearchClearQuery => 'Clear search';

  @override
  String get creatorsSearchSortLabel => 'Sort by';

  @override
  String get creatorsSearchSortNameAscending => 'Name A–Z';

  @override
  String get creatorsSearchSortNameDescending => 'Name Z–A';

  @override
  String get creatorsSearchSearching => 'Searching';

  @override
  String get creatorsSearchEmptyTitle => 'No creators found';

  @override
  String creatorsSearchEmptyMessage(String query) {
    return 'No creator’s name starts with “$query”. Check the spelling.';
  }

  @override
  String get creatorsSearchErrorTitle => 'The search failed';

  @override
  String get creatorsSearchLoadMoreFailed => 'Could not load more creators.';

  @override
  String get creatorsSearchLoading => 'Loading creators';

  @override
  String get creatorsSearchRecent => 'Recent searches';

  @override
  String get creatorsSearchClearRecent => 'Clear';

  @override
  String get creatorsSearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get creatorsSearchNoRecent => 'Search for creators by the start of their name.';
}

/// The translations for English (`en_XA`).
class CreatorsSearchL10nEnXa extends CreatorsSearchL10nEn {
  CreatorsSearchL10nEnXa(): super('en_XA');

  @override
  String get creatorsSearchTitle => '[Šéàŕçĥ çŕéàţóŕš ~~~~~~]';

  @override
  String get creatorsSearchFieldLabel => '[Šéàŕçĥ çŕéàţóŕš ƀý ñàɱé ~~~~~~~~~~]';

  @override
  String get creatorsSearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get creatorsSearchSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get creatorsSearchSortNameAscending => '[Ñàɱé À–Ž ~~~~]';

  @override
  String get creatorsSearchSortNameDescending => '[Ñàɱé Ž–À ~~~~]';

  @override
  String get creatorsSearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get creatorsSearchEmptyTitle => '[Ñó çŕéàţóŕš fóúñð ~~~~~~~]';

  @override
  String creatorsSearchEmptyMessage(String query) {
    return '[Ñó çŕéàţóŕ’š ñàɱé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ. ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get creatorsSearchErrorTitle => '[Ţĥé šéàŕçĥ fàíļéð ~~~~~~~]';

  @override
  String get creatorsSearchLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé çŕéàţóŕš. ~~~~~~~~~~~~]';

  @override
  String get creatorsSearchLoading => '[Ļóàðíñĝ çŕéàţóŕš ~~~~~~~]';

  @override
  String get creatorsSearchRecent => '[Réçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get creatorsSearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get creatorsSearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Pļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get creatorsSearchNoRecent => '[Šéàŕçĥ fóŕ çŕéàţóŕš ƀý ţĥé šţàŕţ óf ţĥéíŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~]';
}
