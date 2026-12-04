// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_orders_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoreOrdersL10nDe extends StoreOrdersL10n {
  StoreOrdersL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storeOrdersTitle => 'Meine Bestellungen';

  @override
  String get storeOrdersLoading => 'Bestellungen werden geladen';

  @override
  String get storeOrdersEmptyTitle => 'Noch keine Bestellungen';

  @override
  String get storeOrdersEmptyMessage => 'Neue Bestellungen erscheinen hier.';

  @override
  String get storeOrdersErrorTitle => 'Bestellungen konnten nicht geladen werden';

  @override
  String get storeOrdersLoadMoreFailed => 'Weitere Bestellungen konnten nicht geladen werden.';

  @override
  String get storeOrdersPreviewOpenDetails => 'Details öffnen';

  @override
  String storeOrdersShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bestellungen',
      one: '1 Bestellung',
      zero: 'Keine Bestellungen',
    );
    return '$_temp0';
  }
}
