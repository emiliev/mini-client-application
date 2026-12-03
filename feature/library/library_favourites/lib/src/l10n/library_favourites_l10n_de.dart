// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_favourites_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LibraryFavouritesL10nDe extends LibraryFavouritesL10n {
  LibraryFavouritesL10nDe([String locale = 'de']) : super(locale);

  @override
  String get libraryFavouritesTitle => 'Favoriten';

  @override
  String get libraryFavouritesLoading => 'Favoriten werden geladen';

  @override
  String get libraryFavouritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get libraryFavouritesEmptyMessage => 'Neue Favoriten erscheinen hier.';

  @override
  String get libraryFavouritesErrorTitle => 'Favoriten konnten nicht geladen werden';

  @override
  String get libraryFavouritesLoadMoreFailed => 'Weitere Favoriten konnten nicht geladen werden.';

  @override
  String get libraryFavouritesPreviewOpenDetails => 'Details öffnen';
}
