// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_reading_lists_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LibraryReadingListsL10nEn extends LibraryReadingListsL10n {
  LibraryReadingListsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get libraryReadingListsTitle => 'Reading lists';

  @override
  String get libraryReadingListsLoading => 'Loading shelves';

  @override
  String get libraryReadingListsEmptyTitle => 'No shelves yet';

  @override
  String get libraryReadingListsEmptyMessage => 'New shelves will show up here.';

  @override
  String get libraryReadingListsErrorTitle => 'Shelves could not be loaded';

  @override
  String get libraryReadingListsLoadMoreFailed => 'Could not load more shelves.';

  @override
  String get libraryReadingListsPreviewOpenDetails => 'Open details';

  @override
  String libraryReadingListsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shelves',
      one: 'One shelf',
      zero: 'No shelves',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class LibraryReadingListsL10nEnXa extends LibraryReadingListsL10nEn {
  LibraryReadingListsL10nEnXa(): super('en_XA');

  @override
  String get libraryReadingListsTitle => '[Réàðíñĝ ļíšţš ~~~~~~]';

  @override
  String get libraryReadingListsLoading => '[Ļóàðíñĝ šĥéļṽéš ~~~~~~]';

  @override
  String get libraryReadingListsEmptyTitle => '[Ñó šĥéļṽéš ýéţ ~~~~~~]';

  @override
  String get libraryReadingListsEmptyMessage => '[Ñéŵ šĥéļṽéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get libraryReadingListsErrorTitle => '[Šĥéļṽéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get libraryReadingListsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé šĥéļṽéš. ~~~~~~~~~~~~]';

  @override
  String get libraryReadingListsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String libraryReadingListsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count šĥéļṽéš',
      one: 'Óñé šĥéļf',
      zero: 'Ñó šĥéļṽéš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
