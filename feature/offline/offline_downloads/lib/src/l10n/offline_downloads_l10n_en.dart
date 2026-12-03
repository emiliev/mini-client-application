// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'offline_downloads_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class OfflineDownloadsL10nEn extends OfflineDownloadsL10n {
  OfflineDownloadsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get offlineDownloadsTitle => 'Downloads';

  @override
  String get offlineDownloadsLoading => 'Loading downloads';

  @override
  String get offlineDownloadsEmptyTitle => 'No downloads yet';

  @override
  String get offlineDownloadsEmptyMessage => 'New downloads will show up here.';

  @override
  String get offlineDownloadsErrorTitle => 'Downloads could not be loaded';

  @override
  String get offlineDownloadsLoadMoreFailed => 'Could not load more downloads.';

  @override
  String get offlineDownloadsPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class OfflineDownloadsL10nEnXa extends OfflineDownloadsL10nEn {
  OfflineDownloadsL10nEnXa(): super('en_XA');

  @override
  String get offlineDownloadsTitle => '[Ðóŵñļóàðš ~~~~]';

  @override
  String get offlineDownloadsLoading => '[Ļóàðíñĝ ðóŵñļóàðš ~~~~~~~]';

  @override
  String get offlineDownloadsEmptyTitle => '[Ñó ðóŵñļóàðš ýéţ ~~~~~~~]';

  @override
  String get offlineDownloadsEmptyMessage => '[Ñéŵ ðóŵñļóàðš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get offlineDownloadsErrorTitle => '[Ðóŵñļóàðš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get offlineDownloadsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ðóŵñļóàðš. ~~~~~~~~~~~~]';

  @override
  String get offlineDownloadsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
