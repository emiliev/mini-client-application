// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_collections_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LibraryCollectionsL10nDe extends LibraryCollectionsL10n {
  LibraryCollectionsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get libraryCollectionsTitle => 'Meine Sammlung';

  @override
  String get libraryCollectionsLoading => 'Bände werden geladen';

  @override
  String get libraryCollectionsEmptyTitle => 'Noch keine Bände';

  @override
  String get libraryCollectionsEmptyMessage => 'Neue Bände erscheinen hier.';

  @override
  String get libraryCollectionsErrorTitle => 'Bände konnten nicht geladen werden';

  @override
  String get libraryCollectionsLoadMoreFailed => 'Weitere Bände konnten nicht geladen werden.';

  @override
  String get libraryCollectionsPreviewOpenDetails => 'Details öffnen';
}
