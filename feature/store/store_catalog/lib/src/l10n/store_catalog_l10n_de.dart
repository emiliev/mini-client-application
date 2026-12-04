// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_catalog_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoreCatalogL10nDe extends StoreCatalogL10n {
  StoreCatalogL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storeCatalogTitle => 'Katalog';

  @override
  String get storeCatalogLoading => 'Produkte werden geladen';

  @override
  String get storeCatalogEmptyTitle => 'Noch keine Produkte';

  @override
  String get storeCatalogEmptyMessage => 'Neue Produkte erscheinen hier.';

  @override
  String get storeCatalogErrorTitle => 'Produkte konnten nicht geladen werden';

  @override
  String get storeCatalogLoadMoreFailed => 'Weitere Produkte konnten nicht geladen werden.';

  @override
  String get storeCatalogPreviewOpenDetails => 'Details öffnen';
}
