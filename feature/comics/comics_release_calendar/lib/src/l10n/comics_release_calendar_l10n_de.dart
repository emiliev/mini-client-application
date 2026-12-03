// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_release_calendar_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsReleaseCalendarL10nDe extends ComicsReleaseCalendarL10n {
  ComicsReleaseCalendarL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsReleaseCalendarTitle => 'Erscheinungskalender';

  @override
  String get comicsReleaseCalendarLoading => 'Neuerscheinungen werden geladen';

  @override
  String get comicsReleaseCalendarEmptyTitle => 'Noch keine Neuerscheinungen';

  @override
  String get comicsReleaseCalendarEmptyMessage => 'Neue Neuerscheinungen erscheinen hier.';

  @override
  String get comicsReleaseCalendarErrorTitle => 'Neuerscheinungen konnten nicht geladen werden';

  @override
  String get comicsReleaseCalendarLoadMoreFailed => 'Weitere Neuerscheinungen konnten nicht geladen werden.';

  @override
  String get comicsReleaseCalendarPreviewOpenDetails => 'Details öffnen';
}
