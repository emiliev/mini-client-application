// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'help_center_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class HelpCenterL10nEn extends HelpCenterL10n {
  HelpCenterL10nEn([String locale = 'en']) : super(locale);

  @override
  String get helpCenterTitle => 'Help centre';

  @override
  String get helpCenterFieldLabel => 'Search topics by title';

  @override
  String get helpCenterClearQuery => 'Clear search';

  @override
  String get helpCenterSortLabel => 'Sort by';

  @override
  String get helpCenterSortTitleAscending => 'Title A–Z';

  @override
  String get helpCenterSortTitleDescending => 'Title Z–A';

  @override
  String get helpCenterSearching => 'Searching';

  @override
  String get helpCenterEmptyTitle => 'No topics found';

  @override
  String helpCenterEmptyMessage(String query) {
    return 'No topic’s title starts with “$query”. Check the spelling.';
  }

  @override
  String get helpCenterErrorTitle => 'The search failed';

  @override
  String get helpCenterLoadMoreFailed => 'Could not load more topics.';

  @override
  String get helpCenterLoading => 'Loading topics';

  @override
  String get helpCenterRecent => 'Recent searches';

  @override
  String get helpCenterClearRecent => 'Clear';

  @override
  String get helpCenterClearFailed => 'Your recent searches could not be cleared. Please try again.';

  @override
  String get helpCenterNoRecent => 'Search for topics by the start of their title.';
}

/// The translations for English (`en_XA`).
class HelpCenterL10nEnXa extends HelpCenterL10nEn {
  HelpCenterL10nEnXa(): super('en_XA');

  @override
  String get helpCenterTitle => '[Ĥéļþ çéñţŕé ~~~~~]';

  @override
  String get helpCenterFieldLabel => '[Šéàŕçĥ ţóþíçš ƀý ţíţļé ~~~~~~~~~]';

  @override
  String get helpCenterClearQuery => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String get helpCenterSortLabel => '[Šóŕţ ƀý ~~~]';

  @override
  String get helpCenterSortTitleAscending => '[Ţíţļé À–Ž ~~~~]';

  @override
  String get helpCenterSortTitleDescending => '[Ţíţļé Ž–À ~~~~]';

  @override
  String get helpCenterSearching => '[Šéàŕçĥíñĝ ~~~~]';

  @override
  String get helpCenterEmptyTitle => '[Ñó ţóþíçš fóúñð ~~~~~~]';

  @override
  String helpCenterEmptyMessage(String query) {
    return '[Ñó ţóþíç’š ţíţļé šţàŕţš ŵíţĥ “$query”. Çĥéçķ ţĥé šþéļļíñĝ. ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get helpCenterErrorTitle => '[Ţĥé šéàŕçĥ fàíļéð ~~~~~~~]';

  @override
  String get helpCenterLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ţóþíçš. ~~~~~~~~~~~]';

  @override
  String get helpCenterLoading => '[Ļóàðíñĝ ţóþíçš ~~~~~~]';

  @override
  String get helpCenterRecent => '[Réçéñţ šéàŕçĥéš ~~~~~~]';

  @override
  String get helpCenterClearRecent => '[Çļéàŕ ~~]';

  @override
  String get helpCenterClearFailed => '[Ýóúŕ ŕéçéñţ šéàŕçĥéš çóúļð ñóţ ƀé çļéàŕéð. Pļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get helpCenterNoRecent => '[Šéàŕçĥ fóŕ ţóþíçš ƀý ţĥé šţàŕţ óf ţĥéíŕ ţíţļé. ~~~~~~~~~~~~~~~~~~~]';
}
