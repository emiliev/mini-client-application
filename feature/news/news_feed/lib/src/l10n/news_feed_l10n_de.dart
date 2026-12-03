// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'news_feed_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class NewsFeedL10nDe extends NewsFeedL10n {
  NewsFeedL10nDe([String locale = 'de']) : super(locale);

  @override
  String get newsFeedTitle => 'Neuigkeiten';

  @override
  String get newsFeedLoading => 'Artikel werden geladen';

  @override
  String get newsFeedEmptyTitle => 'Noch keine Artikel';

  @override
  String get newsFeedEmptyMessage => 'Neue Artikel erscheinen hier.';

  @override
  String get newsFeedErrorTitle => 'Artikel konnten nicht geladen werden';

  @override
  String get newsFeedLoadMoreFailed => 'Weitere Artikel konnten nicht geladen werden.';

  @override
  String get newsFeedPreviewOpenDetails => 'Details öffnen';
}
