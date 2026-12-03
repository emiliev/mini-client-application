// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'library_collections_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LibraryCollectionsL10nEn extends LibraryCollectionsL10n {
  LibraryCollectionsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get libraryCollectionsTitle => 'My collection';

  @override
  String get libraryCollectionsLoading => 'Loading volumes';

  @override
  String get libraryCollectionsEmptyTitle => 'No volumes yet';

  @override
  String get libraryCollectionsEmptyMessage => 'New volumes will show up here.';

  @override
  String get libraryCollectionsErrorTitle => 'Volumes could not be loaded';

  @override
  String get libraryCollectionsLoadMoreFailed => 'Could not load more volumes.';

  @override
  String get libraryCollectionsPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class LibraryCollectionsL10nEnXa extends LibraryCollectionsL10nEn {
  LibraryCollectionsL10nEnXa(): super('en_XA');

  @override
  String get libraryCollectionsTitle => '[Mý çóļļéçţíóñ ~~~~~~]';

  @override
  String get libraryCollectionsLoading => '[Ļóàðíñĝ ṽóļúɱéš ~~~~~~]';

  @override
  String get libraryCollectionsEmptyTitle => '[Ñó ṽóļúɱéš ýéţ ~~~~~~]';

  @override
  String get libraryCollectionsEmptyMessage => '[Ñéŵ ṽóļúɱéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get libraryCollectionsErrorTitle => '[Vóļúɱéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get libraryCollectionsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ṽóļúɱéš. ~~~~~~~~~~~~]';

  @override
  String get libraryCollectionsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
