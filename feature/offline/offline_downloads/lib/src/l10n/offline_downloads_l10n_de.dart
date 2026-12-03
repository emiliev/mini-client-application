// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'offline_downloads_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class OfflineDownloadsL10nDe extends OfflineDownloadsL10n {
  OfflineDownloadsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get offlineDownloadsTitle => 'Downloads';

  @override
  String get offlineDownloadsLoading => 'Downloads werden geladen';

  @override
  String get offlineDownloadsEmptyTitle => 'Noch keine Downloads';

  @override
  String get offlineDownloadsEmptyMessage => 'Neue Downloads erscheinen hier.';

  @override
  String get offlineDownloadsErrorTitle => 'Downloads konnten nicht geladen werden';

  @override
  String get offlineDownloadsLoadMoreFailed => 'Weitere Downloads konnten nicht geladen werden.';

  @override
  String get offlineDownloadsPreviewOpenDetails => 'Details öffnen';
}
