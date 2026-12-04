// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'system_status_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SystemStatusL10nEn extends SystemStatusL10n {
  SystemStatusL10nEn([String locale = 'en']) : super(locale);

  @override
  String get systemStatusTitle => 'System status';

  @override
  String get systemStatusLoading => 'Loading the service';

  @override
  String get systemStatusErrorTitle => 'The service could not be loaded';

  @override
  String get systemStatusNotFoundTitle => 'Service not found';

  @override
  String get systemStatusNotFoundMessage => 'This service does not exist.';

  @override
  String get systemStatusFavouriteAdd => 'Add to favourites';

  @override
  String get systemStatusFavouriteRemove => 'Remove from favourites';

  @override
  String get systemStatusFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get systemStatusFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class SystemStatusL10nEnXa extends SystemStatusL10nEn {
  SystemStatusL10nEnXa(): super('en_XA');

  @override
  String get systemStatusTitle => '[Šýšţéɱ šţàţúš ~~~~~~]';

  @override
  String get systemStatusLoading => '[Ļóàðíñĝ ţĥé šéŕṽíçé ~~~~~~~~]';

  @override
  String get systemStatusErrorTitle => '[Ţĥé šéŕṽíçé çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get systemStatusNotFoundTitle => '[Šéŕṽíçé ñóţ fóúñð ~~~~~~~]';

  @override
  String get systemStatusNotFoundMessage => '[Ţĥíš šéŕṽíçé ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~~]';

  @override
  String get systemStatusFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get systemStatusFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get systemStatusFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get systemStatusFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
