// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoriesSearchL10nEn extends StoriesSearchL10n {
  StoriesSearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storiesSearchTitle => 'Search stories';

  @override
  String get storiesSearchFieldLabel => 'Search stories by title';

  @override
  String get storiesSearchClearQuery => 'Clear search';

  @override
  String get storiesSearchSortLabel => 'Sort by';

  @override
  String get storiesSearchSortTitleAscending => 'Title A–Z';

  @override
  String get storiesSearchSortTitleDescending => 'Title Z–A';

  @override
  String get storiesSearchSearching => 'Searching';

  @override
  String get storiesSearchEmptyTitle => 'No stories found';

  @override
  String storiesSearchEmptyMessage(String query) {
    return 'No story’s title starts with “$query”. Check the spelling.';
  }

  @override
  String get storiesSearchErrorTitle => 'The search failed';

  @override
  String get storiesSearchLoadMoreFailed => 'Could not load more stories.';

  @override
  String get storiesSearchLoading => 'Loading stories';

  @override
  String get storiesSearchRecent => 'Recent searches';

  @override
  String get storiesSearchClearRecent => 'Clear';

  @override
  String get storiesSearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get storiesSearchNoRecent => 'Search for stories by the start of their title.';
}

/// The translations for English (`en_XA`).
class StoriesSearchL10nEnXa extends StoriesSearchL10nEn {
  StoriesSearchL10nEnXa(): super('en_XA');

  @override
  String get storiesSearchTitle => '[Šéàŕçĥ šţóŕíéš ~~~~~~]';

  @override
  String get storiesSearchFieldLabel => '[Šéàŕçĥ šţóŕíéš ƀý ţíţļé ~~~~~~~~~~]';

  @override
  String get storiesSearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get storiesSearchSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get storiesSearchSortTitleAscending => '[Ţíţļé À–Ž ~~~~]';

  @override
  String get storiesSearchSortTitleDescending => '[Ţíţļé Ž–À ~~~~]';

  @override
  String get storiesSearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get storiesSearchEmptyTitle => '[Ñó šţóŕíéš fóúñð ~~~~~~~]';

  @override
  String storiesSearchEmptyMessage(String query) {
    return '[Ñó šţóŕý’š ţíţļé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ. ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get storiesSearchErrorTitle => '[Ţĥé šéàŕçĥ fàíļéð ~~~~~~~]';

  @override
  String get storiesSearchLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé šţóŕíéš. ~~~~~~~~~~~~]';

  @override
  String get storiesSearchLoading => '[Ļóàðíñĝ šţóŕíéš ~~~~~~]';

  @override
  String get storiesSearchRecent => '[Réçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get storiesSearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get storiesSearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Pļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get storiesSearchNoRecent => '[Šéàŕçĥ fóŕ šţóŕíéš ƀý ţĥé šţàŕţ óf ţĥéíŕ ţíţļé. ~~~~~~~~~~~~~~~~~~~]';
}
