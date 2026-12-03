// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_release_calendar_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsReleaseCalendarL10nEn extends ComicsReleaseCalendarL10n {
  ComicsReleaseCalendarL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsReleaseCalendarTitle => 'Release calendar';

  @override
  String get comicsReleaseCalendarLoading => 'Loading releases';

  @override
  String get comicsReleaseCalendarEmptyTitle => 'No releases yet';

  @override
  String get comicsReleaseCalendarEmptyMessage => 'New releases will show up here.';

  @override
  String get comicsReleaseCalendarErrorTitle => 'Releases could not be loaded';

  @override
  String get comicsReleaseCalendarLoadMoreFailed => 'Could not load more releases.';

  @override
  String get comicsReleaseCalendarPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class ComicsReleaseCalendarL10nEnXa extends ComicsReleaseCalendarL10nEn {
  ComicsReleaseCalendarL10nEnXa(): super('en_XA');

  @override
  String get comicsReleaseCalendarTitle => '[Réļéàšé çàļéñðàŕ ~~~~~~~]';

  @override
  String get comicsReleaseCalendarLoading => '[Ļóàðíñĝ ŕéļéàšéš ~~~~~~~]';

  @override
  String get comicsReleaseCalendarEmptyTitle => '[Ñó ŕéļéàšéš ýéţ ~~~~~~]';

  @override
  String get comicsReleaseCalendarEmptyMessage => '[Ñéŵ ŕéļéàšéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get comicsReleaseCalendarErrorTitle => '[Réļéàšéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get comicsReleaseCalendarLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ŕéļéàšéš. ~~~~~~~~~~~~]';

  @override
  String get comicsReleaseCalendarPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
