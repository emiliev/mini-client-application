// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'news_feed_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class NewsFeedL10nEn extends NewsFeedL10n {
  NewsFeedL10nEn([String locale = 'en']) : super(locale);

  @override
  String get newsFeedTitle => 'News';

  @override
  String get newsFeedLoading => 'Loading articles';

  @override
  String get newsFeedEmptyTitle => 'No articles yet';

  @override
  String get newsFeedEmptyMessage => 'New articles will show up here.';

  @override
  String get newsFeedErrorTitle => 'Articles could not be loaded';

  @override
  String get newsFeedLoadMoreFailed => 'Could not load more articles.';

  @override
  String get newsFeedPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class NewsFeedL10nEnXa extends NewsFeedL10nEn {
  NewsFeedL10nEnXa(): super('en_XA');

  @override
  String get newsFeedTitle => '[Ñéŵš ~~]';

  @override
  String get newsFeedLoading => '[Ļóàðíñĝ àŕţíçļéš ~~~~~~~]';

  @override
  String get newsFeedEmptyTitle => '[Ñó àŕţíçļéš ýéţ ~~~~~~]';

  @override
  String get newsFeedEmptyMessage => '[Ñéŵ àŕţíçļéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get newsFeedErrorTitle => '[Àŕţíçļéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get newsFeedLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé àŕţíçļéš. ~~~~~~~~~~~~]';

  @override
  String get newsFeedPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
