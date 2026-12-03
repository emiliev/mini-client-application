// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SeriesListL10nDe extends SeriesListL10n {
  SeriesListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get seriesListTitle => 'Serien';

  @override
  String get seriesListLoading => 'Reihen werden geladen';

  @override
  String get seriesListEmptyTitle => 'Noch keine Reihen';

  @override
  String get seriesListEmptyMessage => 'Neue Reihen erscheinen hier.';

  @override
  String get seriesListErrorTitle => 'Reihen konnten nicht geladen werden';

  @override
  String get seriesListLoadMoreFailed => 'Weitere Reihen konnten nicht geladen werden.';

  @override
  String get seriesListPreviewOpenDetails => 'Details öffnen';
}
