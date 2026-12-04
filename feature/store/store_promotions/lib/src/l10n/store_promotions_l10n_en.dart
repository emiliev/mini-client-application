// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_promotions_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StorePromotionsL10nEn extends StorePromotionsL10n {
  StorePromotionsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storePromotionsTitle => 'Promotions';

  @override
  String get storePromotionsLoading => 'Loading promotions';

  @override
  String get storePromotionsEmptyTitle => 'No promotions yet';

  @override
  String get storePromotionsEmptyMessage => 'New promotions will show up here.';

  @override
  String get storePromotionsErrorTitle => 'Promotions could not be loaded';

  @override
  String get storePromotionsLoadMoreFailed => 'Could not load more promotions.';

  @override
  String get storePromotionsPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class StorePromotionsL10nEnXa extends StorePromotionsL10nEn {
  StorePromotionsL10nEnXa(): super('en_XA');

  @override
  String get storePromotionsTitle => '[Pŕóɱóţíóñš ~~~~]';

  @override
  String get storePromotionsLoading => '[Ļóàðíñĝ þŕóɱóţíóñš ~~~~~~~~]';

  @override
  String get storePromotionsEmptyTitle => '[Ñó þŕóɱóţíóñš ýéţ ~~~~~~~]';

  @override
  String get storePromotionsEmptyMessage => '[Ñéŵ þŕóɱóţíóñš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~~]';

  @override
  String get storePromotionsErrorTitle => '[Pŕóɱóţíóñš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get storePromotionsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé þŕóɱóţíóñš. ~~~~~~~~~~~~~]';

  @override
  String get storePromotionsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
