// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_favourites_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LibraryFavouritesL10nEn extends LibraryFavouritesL10n {
  LibraryFavouritesL10nEn([String locale = 'en']) : super(locale);

  @override
  String get libraryFavouritesTitle => 'Favourites';

  @override
  String get libraryFavouritesLoading => 'Loading favourites';

  @override
  String get libraryFavouritesEmptyTitle => 'No favourites yet';

  @override
  String get libraryFavouritesEmptyMessage => 'New favourites will show up here.';

  @override
  String get libraryFavouritesErrorTitle => 'Favourites could not be loaded';

  @override
  String get libraryFavouritesLoadMoreFailed => 'Could not load more favourites.';

  @override
  String get libraryFavouritesPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class LibraryFavouritesL10nEnXa extends LibraryFavouritesL10nEn {
  LibraryFavouritesL10nEnXa(): super('en_XA');

  @override
  String get libraryFavouritesTitle => '[Fàṽóúŕíţéš ~~~~]';

  @override
  String get libraryFavouritesLoading => '[Ļóàðíñĝ fàṽóúŕíţéš ~~~~~~~~]';

  @override
  String get libraryFavouritesEmptyTitle => '[Ñó fàṽóúŕíţéš ýéţ ~~~~~~~]';

  @override
  String get libraryFavouritesEmptyMessage => '[Ñéŵ fàṽóúŕíţéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~~]';

  @override
  String get libraryFavouritesErrorTitle => '[Fàṽóúŕíţéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get libraryFavouritesLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé fàṽóúŕíţéš. ~~~~~~~~~~~~~]';

  @override
  String get libraryFavouritesPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
