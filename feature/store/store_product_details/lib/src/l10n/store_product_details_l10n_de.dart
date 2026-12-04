// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_product_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoreProductDetailsL10nDe extends StoreProductDetailsL10n {
  StoreProductDetailsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storeProductDetailsTitle => 'Produkt';

  @override
  String get storeProductDetailsLoading => 'Produkt: wird geladen';

  @override
  String get storeProductDetailsErrorTitle => 'Produkt konnte nicht geladen werden';

  @override
  String get storeProductDetailsNotFoundTitle => 'Produkt nicht gefunden';

  @override
  String get storeProductDetailsNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get storeProductDetailsFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get storeProductDetailsFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get storeProductDetailsFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get storeProductDetailsFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
