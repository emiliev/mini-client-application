// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_product_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoreProductDetailsL10nEn extends StoreProductDetailsL10n {
  StoreProductDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storeProductDetailsTitle => 'Product';

  @override
  String get storeProductDetailsLoading => 'Loading the product';

  @override
  String get storeProductDetailsErrorTitle => 'The product could not be loaded';

  @override
  String get storeProductDetailsNotFoundTitle => 'Product not found';

  @override
  String get storeProductDetailsNotFoundMessage => 'This product does not exist.';

  @override
  String get storeProductDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get storeProductDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get storeProductDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get storeProductDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class StoreProductDetailsL10nEnXa extends StoreProductDetailsL10nEn {
  StoreProductDetailsL10nEnXa(): super('en_XA');

  @override
  String get storeProductDetailsTitle => '[Pŕóðúçţ ~~~]';

  @override
  String get storeProductDetailsLoading => '[Ļóàðíñĝ ţĥé þŕóðúçţ ~~~~~~~~]';

  @override
  String get storeProductDetailsErrorTitle => '[Ţĥé þŕóðúçţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get storeProductDetailsNotFoundTitle => '[Pŕóðúçţ ñóţ fóúñð ~~~~~~~]';

  @override
  String get storeProductDetailsNotFoundMessage => '[Ţĥíš þŕóðúçţ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~~]';

  @override
  String get storeProductDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get storeProductDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get storeProductDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get storeProductDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
