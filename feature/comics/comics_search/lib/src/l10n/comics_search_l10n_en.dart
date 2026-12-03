// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsSearchL10nEn extends ComicsSearchL10n {
  ComicsSearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsSearchTitle => 'Search comics';

  @override
  String get comicsSearchFieldLabel => 'Search issues by title';

  @override
  String get comicsSearchClearQuery => 'Clear search';

  @override
  String get comicsSearchSortLabel => 'Sort by';

  @override
  String get comicsSearchSortTitleAscending => 'Title A–Z';

  @override
  String get comicsSearchSortTitleDescending => 'Title Z–A';

  @override
  String get comicsSearchSearching => 'Searching';

  @override
  String get comicsSearchEmptyTitle => 'No issues found';

  @override
  String comicsSearchEmptyMessage(String query) {
    return 'No issue’s title starts with “$query”. Check the spelling.';
  }

  @override
  String get comicsSearchErrorTitle => 'The search failed';

  @override
  String get comicsSearchLoadMoreFailed => 'Could not load more issues.';

  @override
  String get comicsSearchLoading => 'Loading issues';

  @override
  String get comicsSearchRecent => 'Recent searches';

  @override
  String get comicsSearchClearRecent => 'Clear';

  @override
  String get comicsSearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get comicsSearchNoRecent => 'Search for issues by the start of their title.';
}

/// The translations for English (`en_XA`).
class ComicsSearchL10nEnXa extends ComicsSearchL10nEn {
  ComicsSearchL10nEnXa(): super('en_XA');

  @override
  String get comicsSearchTitle => '[Šéàŕçĥ çóɱíçš ~~~~~~]';

  @override
  String get comicsSearchFieldLabel => '[Šéàŕçĥ íššúéš ƀý ţíţļé ~~~~~~~~~]';

  @override
  String get comicsSearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get comicsSearchSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get comicsSearchSortTitleAscending => '[Ţíţļé À–Ž ~~~~]';

  @override
  String get comicsSearchSortTitleDescending => '[Ţíţļé Ž–À ~~~~]';

  @override
  String get comicsSearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get comicsSearchEmptyTitle => '[Ñó íššúéš fóúñð ~~~~~~]';

  @override
  String comicsSearchEmptyMessage(String query) {
    return '[Ñó íššúé’š ţíţļé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ. ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get comicsSearchErrorTitle => '[Ţĥé šéàŕçĥ fàíļéð ~~~~~~~]';

  @override
  String get comicsSearchLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé íššúéš. ~~~~~~~~~~~]';

  @override
  String get comicsSearchLoading => '[Ļóàðíñĝ íššúéš ~~~~~~]';

  @override
  String get comicsSearchRecent => '[Réçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get comicsSearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get comicsSearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Pļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get comicsSearchNoRecent => '[Šéàŕçĥ fóŕ íššúéš ƀý ţĥé šţàŕţ óf ţĥéíŕ ţíţļé. ~~~~~~~~~~~~~~~~~~~]';
}
