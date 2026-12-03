// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'news_article_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class NewsArticleL10nEn extends NewsArticleL10n {
  NewsArticleL10nEn([String locale = 'en']) : super(locale);

  @override
  String get newsArticleTitle => 'Article';

  @override
  String get newsArticleLoading => 'Loading the article';

  @override
  String get newsArticleErrorTitle => 'The article could not be loaded';

  @override
  String get newsArticleNotFoundTitle => 'Article not found';

  @override
  String get newsArticleNotFoundMessage => 'This article does not exist.';

  @override
  String get newsArticleFavouriteAdd => 'Add to favourites';

  @override
  String get newsArticleFavouriteRemove => 'Remove from favourites';

  @override
  String get newsArticleFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get newsArticleFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class NewsArticleL10nEnXa extends NewsArticleL10nEn {
  NewsArticleL10nEnXa(): super('en_XA');

  @override
  String get newsArticleTitle => '[Àŕţíçļé ~~~]';

  @override
  String get newsArticleLoading => '[Ļóàðíñĝ ţĥé àŕţíçļé ~~~~~~~~]';

  @override
  String get newsArticleErrorTitle => '[Ţĥé àŕţíçļé çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get newsArticleNotFoundTitle => '[Àŕţíçļé ñóţ fóúñð ~~~~~~~]';

  @override
  String get newsArticleNotFoundMessage => '[Ţĥíš àŕţíçļé ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~~]';

  @override
  String get newsArticleFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get newsArticleFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get newsArticleFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get newsArticleFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
