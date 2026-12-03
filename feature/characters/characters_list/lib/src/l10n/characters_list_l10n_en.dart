// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CharactersListL10nEn extends CharactersListL10n {
  CharactersListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get charactersListTitle => 'Characters';

  @override
  String get charactersListLoading => 'Loading characters';

  @override
  String get charactersListEmptyTitle => 'No characters yet';

  @override
  String get charactersListEmptyMessage => 'New characters will show up here.';

  @override
  String get charactersListErrorTitle => 'Characters could not be loaded';

  @override
  String get charactersListLoadMoreFailed => 'Could not load more characters.';

  @override
  String get charactersListPreviewSeeFullProfile => 'See full profile';

  @override
  String get charactersListPreviewComics => 'Comics';

  @override
  String get charactersListPreviewComicsLoading => 'Loading comics';

  @override
  String get charactersListPreviewComicsEmpty => 'No comics yet.';

  @override
  String get charactersListPreviewComicsFailed => 'Comics could not be loaded.';

  @override
  String get charactersListSearch => 'Search characters';
}

/// The translations for English (`en_XA`).
class CharactersListL10nEnXa extends CharactersListL10nEn {
  CharactersListL10nEnXa(): super('en_XA');

  @override
  String get charactersListTitle => '[Çĥàŕàçţéŕš ~~~~]';

  @override
  String get charactersListLoading => '[Ļóàðíñĝ çĥàŕàçţéŕš ~~~~~~~~]';

  @override
  String get charactersListEmptyTitle => '[Ñó çĥàŕàçţéŕš ýéţ ~~~~~~~]';

  @override
  String get charactersListEmptyMessage => '[Ñéŵ çĥàŕàçţéŕš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~~]';

  @override
  String get charactersListErrorTitle => '[Çĥàŕàçţéŕš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get charactersListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé çĥàŕàçţéŕš. ~~~~~~~~~~~~~]';

  @override
  String get charactersListPreviewSeeFullProfile => '[Šéé fúļļ þŕófíļé ~~~~~~~]';

  @override
  String get charactersListPreviewComics => '[Çóɱíçš ~~]';

  @override
  String get charactersListPreviewComicsLoading => '[Ļóàðíñĝ çóɱíçš ~~~~~]';

  @override
  String get charactersListPreviewComicsEmpty => '[Ñó çóɱíçš ýéţ. ~~~~~]';

  @override
  String get charactersListPreviewComicsFailed => '[Çóɱíçš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~]';

  @override
  String get charactersListSearch => '[Šéàŕçĥ çĥàŕàçţéŕš ~~~~~~]';
}
