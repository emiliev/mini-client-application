// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_order_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoreOrderDetailsL10nEn extends StoreOrderDetailsL10n {
  StoreOrderDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storeOrderDetailsTitle => 'Order';

  @override
  String get storeOrderDetailsLoading => 'Loading the purchase';

  @override
  String get storeOrderDetailsErrorTitle => 'The purchase could not be loaded';

  @override
  String get storeOrderDetailsNotFoundTitle => 'Purchase not found';

  @override
  String get storeOrderDetailsNotFoundMessage => 'This purchase does not exist.';

  @override
  String get storeOrderDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get storeOrderDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get storeOrderDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get storeOrderDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class StoreOrderDetailsL10nEnXa extends StoreOrderDetailsL10nEn {
  StoreOrderDetailsL10nEnXa(): super('en_XA');

  @override
  String get storeOrderDetailsTitle => '[Óŕðéŕ ~~]';

  @override
  String get storeOrderDetailsLoading => '[Ļóàðíñĝ ţĥé þúŕçĥàšé ~~~~~~~~]';

  @override
  String get storeOrderDetailsErrorTitle => '[Ţĥé þúŕçĥàšé çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get storeOrderDetailsNotFoundTitle => '[Púŕçĥàšé ñóţ fóúñð ~~~~~~~~]';

  @override
  String get storeOrderDetailsNotFoundMessage => '[Ţĥíš þúŕçĥàšé ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~~]';

  @override
  String get storeOrderDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get storeOrderDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get storeOrderDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get storeOrderDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
