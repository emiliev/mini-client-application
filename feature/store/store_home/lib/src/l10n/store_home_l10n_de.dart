// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_home_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoreHomeL10nDe extends StoreHomeL10n {
  StoreHomeL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storeHomeTitle => 'Shop';

  @override
  String get storeHomeBanners => 'Highlights';

  @override
  String get storeHomeDeals => 'Angebote';

  @override
  String get storeHomeCategories => 'Kategorien';

  @override
  String get storeHomeFeatured => 'Empfohlen';

  @override
  String get storeHomeCart => 'Dein Warenkorb';

  @override
  String storeHomeSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get storeHomeBannersError => 'Die Highlights konnten nicht geladen werden.';

  @override
  String get storeHomeDealsError => 'Die Angebote konnten nicht geladen werden.';

  @override
  String get storeHomeCategoriesError => 'Die Kategorien konnten nicht geladen werden.';

  @override
  String get storeHomeFeaturedError => 'Die empfohlenen Comics konnten nicht geladen werden.';

  @override
  String get storeHomeCartError => 'Dein Warenkorb konnte nicht geladen werden.';

  @override
  String get storeHomeBannersEmpty => 'Gerade gibt es keine Highlights.';

  @override
  String get storeHomeDealsEmpty => 'Gerade gibt es keine Angebote.';

  @override
  String get storeHomeCategoriesEmpty => 'Noch keine Kategorien.';

  @override
  String get storeHomeFeaturedEmpty => 'Gerade wird nichts empfohlen.';

  @override
  String get storeHomeCartEmpty => 'Dein Warenkorb ist leer.';

  @override
  String storeHomeDealEndsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Endet in $days Tagen',
      one: 'Endet in 1 Tag',
      zero: 'Endet heute',
    );
    return '$_temp0';
  }

  @override
  String storeHomeDealDiscount(int percent) {
    return '−$percent %';
  }

  @override
  String storeHomeDealPrices(String original, String price) {
    return 'Vorher $original, jetzt $price';
  }

  @override
  String storeHomeCategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Comics',
      one: '1 Comic',
      zero: 'Keine Comics',
    );
    return '$_temp0';
  }

  @override
  String storeHomeCartItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel',
      one: '1 Artikel',
    );
    return '$_temp0';
  }

  @override
  String storeHomeCartTotal(String total) {
    return 'Summe $total';
  }

  @override
  String get storeHomeCartOpen => 'Zum Warenkorb';

  @override
  String get storeHomeCartSignedOut => 'Melde dich an, um deinen Warenkorb zu sehen.';

  @override
  String get storeHomeCartSignIn => 'Anmelden';

  @override
  String get storeHomeCartSigningIn => 'Wir warten auf deine Anmeldung.';

  @override
  String get storeCategoryTitle => 'Kategorie';

  @override
  String get storeCategoryLoading => 'Produkte werden geladen';

  @override
  String get storeCategoryEmptyTitle => 'Hier ist noch nichts';

  @override
  String get storeCategoryEmptyMessage => 'In dieser Kategorie gibt es gerade keine Comics zu kaufen.';

  @override
  String get storeCategoryErrorTitle => 'Die Produkte konnten nicht geladen werden';

  @override
  String get storeCategoryLoadMoreFailed => 'Weitere Produkte konnten nicht geladen werden.';

  @override
  String get storeCategoryNotFoundTitle => 'Diese Kategorie gibt es im Shop nicht';

  @override
  String get storeCategoryNotFoundMessage => 'Vielleicht wurde sie umbenannt oder entfernt.';
}
