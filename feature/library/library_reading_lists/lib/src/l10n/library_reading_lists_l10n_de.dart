// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_reading_lists_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LibraryReadingListsL10nDe extends LibraryReadingListsL10n {
  LibraryReadingListsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get libraryReadingListsTitle => 'Leselisten';

  @override
  String get libraryReadingListsLoading => 'Regale werden geladen';

  @override
  String get libraryReadingListsEmptyTitle => 'Noch keine Regale';

  @override
  String get libraryReadingListsEmptyMessage => 'Neue Regale erscheinen hier.';

  @override
  String get libraryReadingListsErrorTitle => 'Regale konnten nicht geladen werden';

  @override
  String get libraryReadingListsLoadMoreFailed => 'Weitere Regale konnten nicht geladen werden.';

  @override
  String get libraryReadingListsPreviewOpenDetails => 'Details öffnen';

  @override
  String libraryReadingListsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Regale',
      one: '1 Regal',
      zero: 'Keine Regale',
    );
    return '$_temp0';
  }
}
