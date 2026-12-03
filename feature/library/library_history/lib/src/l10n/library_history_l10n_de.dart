// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_history_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LibraryHistoryL10nDe extends LibraryHistoryL10n {
  LibraryHistoryL10nDe([String locale = 'de']) : super(locale);

  @override
  String get libraryHistoryTitle => 'Zuletzt angesehen';

  @override
  String get libraryHistoryLoading => 'Besuche werden geladen';

  @override
  String get libraryHistoryEmptyTitle => 'Noch keine Besuche';

  @override
  String get libraryHistoryEmptyMessage => 'Neue Besuche erscheinen hier.';

  @override
  String get libraryHistoryErrorTitle => 'Besuche konnten nicht geladen werden';

  @override
  String get libraryHistoryLoadMoreFailed => 'Weitere Besuche konnten nicht geladen werden.';

  @override
  String get libraryHistoryPreviewOpenDetails => 'Details öffnen';

  @override
  String libraryHistoryShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Besuche',
      one: '1 Besuch',
      zero: 'Keine Besuche',
    );
    return '$_temp0';
  }
}
