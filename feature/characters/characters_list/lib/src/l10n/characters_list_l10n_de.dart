// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CharactersListL10nDe extends CharactersListL10n {
  CharactersListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get charactersListTitle => 'Figuren';

  @override
  String get charactersListLoading => 'Figuren werden geladen';

  @override
  String get charactersListEmptyTitle => 'Noch keine Figuren';

  @override
  String get charactersListEmptyMessage => 'Neue Figuren erscheinen hier.';

  @override
  String get charactersListErrorTitle => 'Figuren konnten nicht geladen werden';

  @override
  String get charactersListLoadMoreFailed => 'Weitere Figuren konnten nicht geladen werden.';

  @override
  String get charactersListPreviewSeeFullProfile => 'Vollständiges Profil ansehen';

  @override
  String get charactersListPreviewComics => 'Comics';

  @override
  String get charactersListPreviewComicsLoading => 'Comics werden geladen';

  @override
  String get charactersListPreviewComicsEmpty => 'Noch keine Comics.';

  @override
  String get charactersListPreviewComicsFailed => 'Comics konnten nicht geladen werden.';

  @override
  String get charactersListSearch => 'Figuren suchen';
}
