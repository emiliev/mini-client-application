// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_issues_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SeriesIssuesL10nEn extends SeriesIssuesL10n {
  SeriesIssuesL10nEn([String locale = 'en']) : super(locale);

  @override
  String get seriesIssuesTitle => 'Issues';

  @override
  String get seriesIssuesLoading => 'Loading issues';

  @override
  String get seriesIssuesEmptyTitle => 'No issues yet';

  @override
  String get seriesIssuesEmptyMessage => 'New issues will show up here.';

  @override
  String get seriesIssuesErrorTitle => 'Issues could not be loaded';

  @override
  String get seriesIssuesLoadMoreFailed => 'Could not load more issues.';

  @override
  String get seriesIssuesPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class SeriesIssuesL10nEnXa extends SeriesIssuesL10nEn {
  SeriesIssuesL10nEnXa(): super('en_XA');

  @override
  String get seriesIssuesTitle => '[Íššúéš ~~~]';

  @override
  String get seriesIssuesLoading => '[Ļóàðíñĝ íššúéš ~~~~~~]';

  @override
  String get seriesIssuesEmptyTitle => '[Ñó íššúéš ýéţ ~~~~~~]';

  @override
  String get seriesIssuesEmptyMessage => '[Ñéŵ íššúéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get seriesIssuesErrorTitle => '[Íššúéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get seriesIssuesLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé íššúéš. ~~~~~~~~~~~]';

  @override
  String get seriesIssuesPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
