// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_collection_stats_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LibraryCollectionStatsL10nDe extends LibraryCollectionStatsL10n {
  LibraryCollectionStatsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get libraryCollectionStatsTitle => 'Sammlungsstatistik';

  @override
  String libraryCollectionStatsSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get libraryCollectionStatsOwned => 'Eigene Bände';

  @override
  String get libraryCollectionStatsOwnedError => 'Bände konnten nicht geladen werden.';

  @override
  String get libraryCollectionStatsOwnedEmpty => 'Gerade keine Bände.';

  @override
  String get libraryCollectionStatsShelves => 'Leselisten';

  @override
  String get libraryCollectionStatsShelvesError => 'Regale konnten nicht geladen werden.';

  @override
  String get libraryCollectionStatsShelvesEmpty => 'Gerade keine Regale.';

  @override
  String get libraryCollectionStatsFavourites => 'Favoriten';

  @override
  String get libraryCollectionStatsFavouritesError => 'Favoriten konnten nicht geladen werden.';

  @override
  String get libraryCollectionStatsFavouritesEmpty => 'Gerade keine Favoriten.';
}
