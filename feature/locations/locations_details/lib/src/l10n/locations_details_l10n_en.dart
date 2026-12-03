// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'locations_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LocationsDetailsL10nEn extends LocationsDetailsL10n {
  LocationsDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get locationsDetailsTitle => 'Location';

  @override
  String get locationsDetailsLoading => 'Loading the location';

  @override
  String get locationsDetailsErrorTitle => 'The location could not be loaded';

  @override
  String get locationsDetailsNotFoundTitle => 'Location not found';

  @override
  String get locationsDetailsNotFoundMessage => 'This location does not exist.';

  @override
  String get locationsDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get locationsDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get locationsDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get locationsDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class LocationsDetailsL10nEnXa extends LocationsDetailsL10nEn {
  LocationsDetailsL10nEnXa(): super('en_XA');

  @override
  String get locationsDetailsTitle => '[Ļóçàţíóñ ~~~~]';

  @override
  String get locationsDetailsLoading => '[Ļóàðíñĝ ţĥé ļóçàţíóñ ~~~~~~~~]';

  @override
  String get locationsDetailsErrorTitle => '[Ţĥé ļóçàţíóñ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get locationsDetailsNotFoundTitle => '[Ļóçàţíóñ ñóţ fóúñð ~~~~~~~~]';

  @override
  String get locationsDetailsNotFoundMessage => '[Ţĥíš ļóçàţíóñ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~~]';

  @override
  String get locationsDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get locationsDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get locationsDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get locationsDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
