// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsListL10nDe extends ComicsListL10n {
  ComicsListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsListTitle => 'Comics';

  @override
  String get comicsListLoading => 'Ausgaben werden geladen';

  @override
  String get comicsListEmptyTitle => 'Noch keine Ausgaben';

  @override
  String get comicsListEmptyMessage => 'Neue Ausgaben erscheinen hier.';

  @override
  String get comicsListErrorTitle => 'Ausgaben konnten nicht geladen werden';

  @override
  String get comicsListLoadMoreFailed => 'Weitere Ausgaben konnten nicht geladen werden.';

  @override
  String get comicsListPreviewOpenDetails => 'Details öffnen';

  @override
  String comicsListShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ausgaben',
      one: '1 Ausgabe',
      zero: 'Keine Ausgaben',
    );
    return '$_temp0';
  }
}
