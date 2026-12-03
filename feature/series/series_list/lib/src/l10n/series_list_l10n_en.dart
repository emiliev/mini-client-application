// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SeriesListL10nEn extends SeriesListL10n {
  SeriesListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get seriesListTitle => 'Series';

  @override
  String get seriesListLoading => 'Loading runs';

  @override
  String get seriesListEmptyTitle => 'No runs yet';

  @override
  String get seriesListEmptyMessage => 'New runs will show up here.';

  @override
  String get seriesListErrorTitle => 'Runs could not be loaded';

  @override
  String get seriesListLoadMoreFailed => 'Could not load more runs.';

  @override
  String get seriesListPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class SeriesListL10nEnXa extends SeriesListL10nEn {
  SeriesListL10nEnXa(): super('en_XA');

  @override
  String get seriesListTitle => '[Šéŕíéš ~~~]';

  @override
  String get seriesListLoading => '[Ļóàðíñĝ ŕúñš ~~~~~]';

  @override
  String get seriesListEmptyTitle => '[Ñó ŕúñš ýéţ ~~~~~]';

  @override
  String get seriesListEmptyMessage => '[Ñéŵ ŕúñš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~]';

  @override
  String get seriesListErrorTitle => '[Rúñš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~]';

  @override
  String get seriesListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ŕúñš. ~~~~~~~~~~]';

  @override
  String get seriesListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
