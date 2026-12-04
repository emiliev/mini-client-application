// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_orders_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoreOrdersL10nEn extends StoreOrdersL10n {
  StoreOrdersL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storeOrdersTitle => 'My orders';

  @override
  String get storeOrdersLoading => 'Loading purchases';

  @override
  String get storeOrdersEmptyTitle => 'No purchases yet';

  @override
  String get storeOrdersEmptyMessage => 'New purchases will show up here.';

  @override
  String get storeOrdersErrorTitle => 'Purchases could not be loaded';

  @override
  String get storeOrdersLoadMoreFailed => 'Could not load more purchases.';

  @override
  String get storeOrdersPreviewOpenDetails => 'Open details';

  @override
  String storeOrdersShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count purchases',
      one: 'One purchase',
      zero: 'No purchases',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class StoreOrdersL10nEnXa extends StoreOrdersL10nEn {
  StoreOrdersL10nEnXa(): super('en_XA');

  @override
  String get storeOrdersTitle => '[Mý óŕðéŕš ~~~~]';

  @override
  String get storeOrdersLoading => '[Ļóàðíñĝ þúŕçĥàšéš ~~~~~~~]';

  @override
  String get storeOrdersEmptyTitle => '[Ñó þúŕçĥàšéš ýéţ ~~~~~~~]';

  @override
  String get storeOrdersEmptyMessage => '[Ñéŵ þúŕçĥàšéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get storeOrdersErrorTitle => '[Púŕçĥàšéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get storeOrdersLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé þúŕçĥàšéš. ~~~~~~~~~~~~]';

  @override
  String get storeOrdersPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String storeOrdersShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þúŕçĥàšéš',
      one: 'Óñé þúŕçĥàšé',
      zero: 'Ñó þúŕçĥàšéš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
