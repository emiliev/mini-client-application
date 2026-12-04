// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_catalog_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoreCatalogL10nEn extends StoreCatalogL10n {
  StoreCatalogL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storeCatalogTitle => 'Catalogue';

  @override
  String get storeCatalogLoading => 'Loading products';

  @override
  String get storeCatalogEmptyTitle => 'No products yet';

  @override
  String get storeCatalogEmptyMessage => 'New products will show up here.';

  @override
  String get storeCatalogErrorTitle => 'Products could not be loaded';

  @override
  String get storeCatalogLoadMoreFailed => 'Could not load more products.';

  @override
  String get storeCatalogPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class StoreCatalogL10nEnXa extends StoreCatalogL10nEn {
  StoreCatalogL10nEnXa(): super('en_XA');

  @override
  String get storeCatalogTitle => '[Çàţàļóĝúé ~~~~]';

  @override
  String get storeCatalogLoading => '[Ļóàðíñĝ þŕóðúçţš ~~~~~~~]';

  @override
  String get storeCatalogEmptyTitle => '[Ñó þŕóðúçţš ýéţ ~~~~~~]';

  @override
  String get storeCatalogEmptyMessage => '[Ñéŵ þŕóðúçţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get storeCatalogErrorTitle => '[Pŕóðúçţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get storeCatalogLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé þŕóðúçţš. ~~~~~~~~~~~~]';

  @override
  String get storeCatalogPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
