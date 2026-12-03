// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_issues_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SeriesIssuesL10nDe extends SeriesIssuesL10n {
  SeriesIssuesL10nDe([String locale = 'de']) : super(locale);

  @override
  String get seriesIssuesTitle => 'Ausgaben';

  @override
  String get seriesIssuesLoading => 'Ausgaben werden geladen';

  @override
  String get seriesIssuesEmptyTitle => 'Noch keine Ausgaben';

  @override
  String get seriesIssuesEmptyMessage => 'Neue Ausgaben erscheinen hier.';

  @override
  String get seriesIssuesErrorTitle => 'Ausgaben konnten nicht geladen werden';

  @override
  String get seriesIssuesLoadMoreFailed => 'Weitere Ausgaben konnten nicht geladen werden.';

  @override
  String get seriesIssuesPreviewOpenDetails => 'Details öffnen';
}
