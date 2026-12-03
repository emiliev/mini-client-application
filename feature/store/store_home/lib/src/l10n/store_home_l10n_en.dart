// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_home_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoreHomeL10nEn extends StoreHomeL10n {
  StoreHomeL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storeHomeTitle => 'Store';

  @override
  String get storeHomeBanners => 'Highlights';

  @override
  String get storeHomeDeals => 'Deals';

  @override
  String get storeHomeCategories => 'Categories';

  @override
  String get storeHomeFeatured => 'Featured';

  @override
  String get storeHomeCart => 'Your cart';

  @override
  String storeHomeSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get storeHomeBannersError => 'The highlights could not be loaded.';

  @override
  String get storeHomeDealsError => 'The deals could not be loaded.';

  @override
  String get storeHomeCategoriesError => 'The categories could not be loaded.';

  @override
  String get storeHomeFeaturedError => 'The featured comics could not be loaded.';

  @override
  String get storeHomeCartError => 'Your cart could not be loaded.';

  @override
  String get storeHomeBannersEmpty => 'No highlights right now.';

  @override
  String get storeHomeDealsEmpty => 'No deals right now.';

  @override
  String get storeHomeCategoriesEmpty => 'No categories yet.';

  @override
  String get storeHomeFeaturedEmpty => 'Nothing is featured right now.';

  @override
  String get storeHomeCartEmpty => 'Your cart is empty.';

  @override
  String storeHomeDealEndsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ends in $days days',
      one: 'Ends in 1 day',
      zero: 'Ends today',
    );
    return '$_temp0';
  }

  @override
  String storeHomeDealDiscount(int percent) {
    return '−$percent%';
  }

  @override
  String storeHomeDealPrices(String original, String price) {
    return 'Was $original, now $price';
  }

  @override
  String storeHomeCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comics',
      one: '1 comic',
      zero: 'No comics',
    );
    return '$_temp0';
  }

  @override
  String storeHomeCartItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String storeHomeCartTotal(String total) {
    return 'Total $total';
  }

  @override
  String get storeHomeCartOpen => 'View cart';

  @override
  String get storeHomeCartSignedOut => 'Sign in to see your cart.';

  @override
  String get storeHomeCartSignIn => 'Sign in';

  @override
  String get storeHomeCartSigningIn => 'Waiting for you to sign in.';

  @override
  String get storeCategoryTitle => 'Category';

  @override
  String get storeCategoryLoading => 'Loading products';

  @override
  String get storeCategoryEmptyTitle => 'Nothing here yet';

  @override
  String get storeCategoryEmptyMessage => 'This category has no comics for sale right now.';

  @override
  String get storeCategoryErrorTitle => 'The products could not be loaded';

  @override
  String get storeCategoryLoadMoreFailed => 'More products could not be loaded.';

  @override
  String get storeCategoryNotFoundTitle => 'This category is not in the store';

  @override
  String get storeCategoryNotFoundMessage => 'It may have been renamed or removed.';
}

/// The translations for English (`en_XA`).
class StoreHomeL10nEnXa extends StoreHomeL10nEn {
  StoreHomeL10nEnXa(): super('en_XA');

  @override
  String get storeHomeTitle => '[Šţóŕé ~~]';

  @override
  String get storeHomeBanners => '[Ĥíĝĥļíĝĥţš ~~~~]';

  @override
  String get storeHomeDeals => '[Ðéàļš ~~]';

  @override
  String get storeHomeCategories => '[Çàţéĝóŕíéš ~~~~]';

  @override
  String get storeHomeFeatured => '[Ƒéàţúŕéð ~~~]';

  @override
  String get storeHomeCart => '[Ýóúŕ çàŕţ ~~~~]';

  @override
  String storeHomeSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~]';
  }

  @override
  String get storeHomeBannersError => '[Ţĥé ĥíĝĥļíĝĥţš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get storeHomeDealsError => '[Ţĥé ðéàļš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~]';

  @override
  String get storeHomeCategoriesError => '[Ţĥé çàţéĝóŕíéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get storeHomeFeaturedError => '[Ţĥé ƒéàţúŕéð çóɱíçš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~~~]';

  @override
  String get storeHomeCartError => '[Ýóúŕ çàŕţ çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~]';

  @override
  String get storeHomeBannersEmpty => '[Ñó ĥíĝĥļíĝĥţš ŕíĝĥţ ñóŵ. ~~~~~~~~~~]';

  @override
  String get storeHomeDealsEmpty => '[Ñó ðéàļš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get storeHomeCategoriesEmpty => '[Ñó çàţéĝóŕíéš ýéţ. ~~~~~~~]';

  @override
  String get storeHomeFeaturedEmpty => '[Ñóţĥíñĝ íš ƒéàţúŕéð ŕíĝĥţ ñóŵ. ~~~~~~~~~~~~]';

  @override
  String get storeHomeCartEmpty => '[Ýóúŕ çàŕţ íš éɱþţý. ~~~~~~~~]';

  @override
  String storeHomeDealEndsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Éñðš íñ $days ðàýš',
      one: 'Éñðš íñ 1 ðàý',
      zero: 'Éñðš ţóðàý',
    );
    return '[$_temp0 ~~~~~~]';
  }

  @override
  String storeHomeDealDiscount(int percent) {
    return '[−$percent% ~~]';
  }

  @override
  String storeHomeDealPrices(String original, String price) {
    return '[Ŵàš $original, ñóŵ $price ~~~~~~]';
  }

  @override
  String storeHomeCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çóɱíçš',
      one: '1 çóɱíç',
      zero: 'Ñó çóɱíçš',
    );
    return '[$_temp0 ~~~~]';
  }

  @override
  String storeHomeCartItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count íţéɱš',
      one: '1 íţéɱ',
    );
    return '[$_temp0 ~~~~]';
  }

  @override
  String storeHomeCartTotal(String total) {
    return '[Ţóţàļ $total ~~~~]';
  }

  @override
  String get storeHomeCartOpen => '[Víéŵ çàŕţ ~~~~]';

  @override
  String get storeHomeCartSignedOut => '[Šíĝñ íñ ţó šéé ýóúŕ çàŕţ. ~~~~~~~~~~]';

  @override
  String get storeHomeCartSignIn => '[Šíĝñ íñ ~~~]';

  @override
  String get storeHomeCartSigningIn => '[Ŵàíţíñĝ ƒóŕ ýóú ţó šíĝñ íñ. ~~~~~~~~~~~]';

  @override
  String get storeCategoryTitle => '[Çàţéĝóŕý ~~~]';

  @override
  String get storeCategoryLoading => '[Ļóàðíñĝ þŕóðúçţš ~~~~~~]';

  @override
  String get storeCategoryEmptyTitle => '[Ñóţĥíñĝ ĥéŕé ýéţ ~~~~~~]';

  @override
  String get storeCategoryEmptyMessage => '[Ţĥíš çàţéĝóŕý ĥàš ñó çóɱíçš ƒóŕ šàļé ŕíĝĥţ ñóŵ. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get storeCategoryErrorTitle => '[Ţĥé þŕóðúçţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get storeCategoryLoadMoreFailed => '[Ɱóŕé þŕóðúçţš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get storeCategoryNotFoundTitle => '[Ţĥíš çàţéĝóŕý íš ñóţ íñ ţĥé šţóŕé ~~~~~~~~~~~~~]';

  @override
  String get storeCategoryNotFoundMessage => '[Íţ ɱàý ĥàvé ƀééñ ŕéñàɱéð óŕ ŕéɱóvéð. ~~~~~~~~~~~~~~]';
}
