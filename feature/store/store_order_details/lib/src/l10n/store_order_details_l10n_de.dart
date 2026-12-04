// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_order_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoreOrderDetailsL10nDe extends StoreOrderDetailsL10n {
  StoreOrderDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storeOrderDetailsTitle => 'Bestellung';

  @override
  String get storeOrderDetailsLoading => 'Bestellung: wird geladen';

  @override
  String get storeOrderDetailsErrorTitle => 'Bestellung konnte nicht geladen werden';

  @override
  String get storeOrderDetailsNotFoundTitle => 'Bestellung nicht gefunden';

  @override
  String get storeOrderDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get storeOrderDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get storeOrderDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get storeOrderDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get storeOrderDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
