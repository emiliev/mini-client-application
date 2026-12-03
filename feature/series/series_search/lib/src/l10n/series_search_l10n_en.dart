// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SeriesSearchL10nEn extends SeriesSearchL10n {
  SeriesSearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get seriesSearchTitle => 'Search series';

  @override
  String get seriesSearchFieldLabel => 'Search runs by title';

  @override
  String get seriesSearchClearQuery => 'Clear search';

  @override
  String get seriesSearchSortLabel => 'Sort by';

  @override
  String get seriesSearchSortTitleAscending => 'Title A–Z';

  @override
  String get seriesSearchSortTitleDescending => 'Title Z–A';

  @override
  String get seriesSearchSearching => 'Searching';

  @override
  String get seriesSearchEmptyTitle => 'No runs found';

  @override
  String seriesSearchEmptyMessage(String query) {
    return 'No run’s title starts with “$query”. Check the spelling.';
  }

  @override
  String get seriesSearchErrorTitle => 'The search failed';

  @override
  String get seriesSearchLoadMoreFailed => 'Could not load more runs.';

  @override
  String get seriesSearchLoading => 'Loading runs';

  @override
  String get seriesSearchRecent => 'Recent searches';

  @override
  String get seriesSearchClearRecent => 'Clear';

  @override
  String get seriesSearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get seriesSearchNoRecent => 'Search for runs by the start of their title.';
}

/// The translations for English (`en_XA`).
class SeriesSearchL10nEnXa extends SeriesSearchL10nEn {
  SeriesSearchL10nEnXa(): super('en_XA');

  @override
  String get seriesSearchTitle => '[Šéàŕçĥ šéŕíéš ~~~~~~]';

  @override
  String get seriesSearchFieldLabel => '[Šéàŕçĥ ŕúñš ƀý ţíţļé ~~~~~~~~]';

  @override
  String get seriesSearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get seriesSearchSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get seriesSearchSortTitleAscending => '[Ţíţļé À–Ž ~~~~]';

  @override
  String get seriesSearchSortTitleDescending => '[Ţíţļé Ž–À ~~~~]';

  @override
  String get seriesSearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get seriesSearchEmptyTitle => '[Ñó ŕúñš fóúñð ~~~~~~]';

  @override
  String seriesSearchEmptyMessage(String query) {
    return '[Ñó ŕúñ’š ţíţļé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ. ~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get seriesSearchErrorTitle => '[Ţĥé šéàŕçĥ fàíļéð ~~~~~~~]';

  @override
  String get seriesSearchLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ŕúñš. ~~~~~~~~~~]';

  @override
  String get seriesSearchLoading => '[Ļóàðíñĝ ŕúñš ~~~~~]';

  @override
  String get seriesSearchRecent => '[Réçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get seriesSearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get seriesSearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Pļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get seriesSearchNoRecent => '[Šéàŕçĥ fóŕ ŕúñš ƀý ţĥé šţàŕţ óf ţĥéíŕ ţíţļé. ~~~~~~~~~~~~~~~~~~]';
}
