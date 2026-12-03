// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_search_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DiscoverySearchL10nEn extends DiscoverySearchL10n {
  DiscoverySearchL10nEn([String locale = 'en']) : super(locale);

  @override
  String get discoverySearchTitle => 'Search';

  @override
  String get discoverySearchFieldLabel => 'Search characters and comics';

  @override
  String get discoverySearchClearQuery => 'Clear search';

  @override
  String get discoverySearchFilterAll => 'All';

  @override
  String get discoverySearchCharacters => 'Characters';

  @override
  String get discoverySearchComics => 'Comics';

  @override
  String discoverySearchCharactersSection(int count) {
    return 'Characters ($count)';
  }

  @override
  String discoverySearchComicsSection(int count) {
    return 'Comics ($count)';
  }

  @override
  String discoverySearchShowMore(int shown) {
    return 'Show $shown';
  }

  @override
  String discoverySearchShowing(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get discoverySearchSearching => 'Searching';

  @override
  String get discoverySearchEmptyTitle => 'No results';

  @override
  String discoverySearchEmptyMessage(String query) {
    return 'Nothing matches “$query”. Check the spelling or try another name.';
  }

  @override
  String discoverySearchNoCharacters(String query) {
    return 'No characters match “$query”.';
  }

  @override
  String discoverySearchNoComics(String query) {
    return 'No comics match “$query”.';
  }

  @override
  String get discoverySearchErrorTitle => 'The search failed';

  @override
  String get discoverySearchRecent => 'Recent searches';

  @override
  String get discoverySearchClearRecent => 'Clear';

  @override
  String get discoverySearchClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get discoverySearchNoRecent => 'Search for characters and comics by name.';
}

/// The translations for English (`en_XA`).
class DiscoverySearchL10nEnXa extends DiscoverySearchL10nEn {
  DiscoverySearchL10nEnXa(): super('en_XA');

  @override
  String get discoverySearchTitle => '[Šéàŕçĥ ~~]';

  @override
  String get discoverySearchFieldLabel => '[Šéàŕçĥ çĥàŕàçţéŕš àñð çóɱíçš ~~~~~~~~~~~]';

  @override
  String get discoverySearchClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get discoverySearchFilterAll => '[Àļļ ~]';

  @override
  String get discoverySearchCharacters => '[Çĥàŕàçţéŕš ~~~~]';

  @override
  String get discoverySearchComics => '[Çóɱíçš ~~]';

  @override
  String discoverySearchCharactersSection(int count) {
    return '[Çĥàŕàçţéŕš ($count) ~~~~~]';
  }

  @override
  String discoverySearchComicsSection(int count) {
    return '[Çóɱíçš ($count) ~~~~]';
  }

  @override
  String discoverySearchShowMore(int shown) {
    return '[Šĥóŵ $shown ~~]';
  }

  @override
  String discoverySearchShowing(int shown, int total) {
    return '[Šĥóŵíñĝ $shown óƀ $total ~~~~~]';
  }

  @override
  String get discoverySearchSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get discoverySearchEmptyTitle => '[Ñó ŕéšúļţš ~~~~]';

  @override
  String discoverySearchEmptyMessage(String query) {
    return '[Ñóţĥíñĝ ɱàţçĥéš “$query”. Çĥéçķ ţĥé šþéļļíñĝ óŕ ţŕý àñóţĥéŕ ñàɱé. ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String discoverySearchNoCharacters(String query) {
    return '[Ñó çĥàŕàçţéŕš ɱàţçĥ “$query”. ~~~~~~~~~]';
  }

  @override
  String discoverySearchNoComics(String query) {
    return '[Ñó çóɱíçš ɱàţçĥ “$query”. ~~~~~~~~]';
  }

  @override
  String get discoverySearchErrorTitle => '[Ţĥé šéàŕçĥ ƀàíļéð ~~~~~~~]';

  @override
  String get discoverySearchRecent => '[Ŕéçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get discoverySearchClearRecent => '[Çļéàŕ ~~]';

  @override
  String get discoverySearchClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Þļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get discoverySearchNoRecent => '[Šéàŕçĥ ƀóŕ çĥàŕàçţéŕš àñð çóɱíçš ƀý ñàɱé. ~~~~~~~~~~~~~~~~]';
}
