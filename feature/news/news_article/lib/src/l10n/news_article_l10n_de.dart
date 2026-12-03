// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'news_article_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class NewsArticleL10nDe extends NewsArticleL10n {
  NewsArticleL10nDe([String locale = 'de']) : super(locale);

  @override
  String get newsArticleTitle => 'Artikel';

  @override
  String get newsArticleLoading => 'Artikel: wird geladen';

  @override
  String get newsArticleErrorTitle => 'Artikel konnte nicht geladen werden';

  @override
  String get newsArticleNotFoundTitle => 'Artikel nicht gefunden';

  @override
  String get newsArticleNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get newsArticleFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get newsArticleFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get newsArticleFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get newsArticleFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
