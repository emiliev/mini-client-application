// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_appearances_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CharactersAppearancesL10nDe extends CharactersAppearancesL10n {
  CharactersAppearancesL10nDe([String locale = 'de']) : super(locale);

  @override
  String get charactersAppearancesTitle => 'Auftritte';

  @override
  String get charactersAppearancesLoading => 'Auftritte werden geladen';

  @override
  String get charactersAppearancesEmptyTitle => 'Noch keine Auftritte';

  @override
  String get charactersAppearancesEmptyMessage => 'Neue Auftritte erscheinen hier.';

  @override
  String get charactersAppearancesErrorTitle => 'Auftritte konnten nicht geladen werden';

  @override
  String get charactersAppearancesLoadMoreFailed => 'Weitere Auftritte konnten nicht geladen werden.';

  @override
  String get charactersAppearancesPreviewOpenDetails => 'Details öffnen';

  @override
  String charactersAppearancesShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Auftritte',
      one: '1 Auftritt',
      zero: 'Keine Auftritte',
    );
    return '$_temp0';
  }
}
