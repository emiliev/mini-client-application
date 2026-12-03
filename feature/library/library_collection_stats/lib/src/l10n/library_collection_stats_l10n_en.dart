// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_collection_stats_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LibraryCollectionStatsL10nEn extends LibraryCollectionStatsL10n {
  LibraryCollectionStatsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get libraryCollectionStatsTitle => 'Collection stats';

  @override
  String libraryCollectionStatsSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get libraryCollectionStatsOwned => 'Owned volumes';

  @override
  String get libraryCollectionStatsOwnedError => 'The volumes could not be loaded.';

  @override
  String get libraryCollectionStatsOwnedEmpty => 'No volumes right now.';

  @override
  String get libraryCollectionStatsShelves => 'Reading lists';

  @override
  String get libraryCollectionStatsShelvesError => 'The shelves could not be loaded.';

  @override
  String get libraryCollectionStatsShelvesEmpty => 'No shelves right now.';

  @override
  String get libraryCollectionStatsFavourites => 'Favourites';

  @override
  String get libraryCollectionStatsFavouritesError => 'The favourites could not be loaded.';

  @override
  String get libraryCollectionStatsFavouritesEmpty => 'No favourites right now.';
}

/// The translations for English (`en_XA`).
class LibraryCollectionStatsL10nEnXa extends LibraryCollectionStatsL10nEn {
  LibraryCollectionStatsL10nEnXa(): super('en_XA');

  @override
  String get libraryCollectionStatsTitle => '[Çóļļéçţíóñ šţàţš ~~~~~~~]';

  @override
  String libraryCollectionStatsSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~~~~]';
  }

  @override
  String get libraryCollectionStatsOwned => '[Óŵñéð ṽóļúɱéš ~~~~~~]';

  @override
  String get libraryCollectionStatsOwnedError => '[Ţĥé ṽóļúɱéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get libraryCollectionStatsOwnedEmpty => '[Ñó ṽóļúɱéš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';

  @override
  String get libraryCollectionStatsShelves => '[Réàðíñĝ ļíšţš ~~~~~~]';

  @override
  String get libraryCollectionStatsShelvesError => '[Ţĥé šĥéļṽéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get libraryCollectionStatsShelvesEmpty => '[Ñó šĥéļṽéš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';

  @override
  String get libraryCollectionStatsFavourites => '[Fàṽóúŕíţéš ~~~~]';

  @override
  String get libraryCollectionStatsFavouritesError => '[Ţĥé fàṽóúŕíţéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get libraryCollectionStatsFavouritesEmpty => '[Ñó fàṽóúŕíţéš ŕíĝĥţ ñóŵ. ~~~~~~~~~~]';
}
