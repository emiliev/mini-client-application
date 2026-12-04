// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_promotions_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StorePromotionsL10nDe extends StorePromotionsL10n {
  StorePromotionsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storePromotionsTitle => 'Aktionen';

  @override
  String get storePromotionsLoading => 'Aktionen werden geladen';

  @override
  String get storePromotionsEmptyTitle => 'Noch keine Aktionen';

  @override
  String get storePromotionsEmptyMessage => 'Neue Aktionen erscheinen hier.';

  @override
  String get storePromotionsErrorTitle => 'Aktionen konnten nicht geladen werden';

  @override
  String get storePromotionsLoadMoreFailed => 'Weitere Aktionen konnten nicht geladen werden.';

  @override
  String get storePromotionsPreviewOpenDetails => 'Details öffnen';
}
