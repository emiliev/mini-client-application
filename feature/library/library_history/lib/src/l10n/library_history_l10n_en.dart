// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_history_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LibraryHistoryL10nEn extends LibraryHistoryL10n {
  LibraryHistoryL10nEn([String locale = 'en']) : super(locale);

  @override
  String get libraryHistoryTitle => 'Recently viewed';

  @override
  String get libraryHistoryLoading => 'Loading visits';

  @override
  String get libraryHistoryEmptyTitle => 'No visits yet';

  @override
  String get libraryHistoryEmptyMessage => 'New visits will show up here.';

  @override
  String get libraryHistoryErrorTitle => 'Visits could not be loaded';

  @override
  String get libraryHistoryLoadMoreFailed => 'Could not load more visits.';

  @override
  String get libraryHistoryPreviewOpenDetails => 'Open details';

  @override
  String libraryHistoryShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visits',
      one: 'One visit',
      zero: 'No visits',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class LibraryHistoryL10nEnXa extends LibraryHistoryL10nEn {
  LibraryHistoryL10nEnXa(): super('en_XA');

  @override
  String get libraryHistoryTitle => '[Réçéñţļý ṽíéŵéð ~~~~~~]';

  @override
  String get libraryHistoryLoading => '[Ļóàðíñĝ ṽíšíţš ~~~~~~]';

  @override
  String get libraryHistoryEmptyTitle => '[Ñó ṽíšíţš ýéţ ~~~~~~]';

  @override
  String get libraryHistoryEmptyMessage => '[Ñéŵ ṽíšíţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get libraryHistoryErrorTitle => '[Víšíţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get libraryHistoryLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ṽíšíţš. ~~~~~~~~~~~]';

  @override
  String get libraryHistoryPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String libraryHistoryShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ṽíšíţš',
      one: 'Óñé ṽíšíţ',
      zero: 'Ñó ṽíšíţš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
