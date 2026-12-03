// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CreatorsDetailsL10nEn extends CreatorsDetailsL10n {
  CreatorsDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get creatorsDetailsTitle => 'Creator';

  @override
  String get creatorsDetailsLoading => 'Loading the creator';

  @override
  String get creatorsDetailsErrorTitle => 'The creator could not be loaded';

  @override
  String get creatorsDetailsNotFoundTitle => 'Creator not found';

  @override
  String get creatorsDetailsNotFoundMessage => 'This creator does not exist.';

  @override
  String get creatorsDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get creatorsDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get creatorsDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get creatorsDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class CreatorsDetailsL10nEnXa extends CreatorsDetailsL10nEn {
  CreatorsDetailsL10nEnXa(): super('en_XA');

  @override
  String get creatorsDetailsTitle => '[Çŕéàţóŕ ~~~]';

  @override
  String get creatorsDetailsLoading => '[Ļóàðíñĝ ţĥé çŕéàţóŕ ~~~~~~~~]';

  @override
  String get creatorsDetailsErrorTitle => '[Ţĥé çŕéàţóŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get creatorsDetailsNotFoundTitle => '[Çŕéàţóŕ ñóţ fóúñð ~~~~~~~]';

  @override
  String get creatorsDetailsNotFoundMessage => '[Ţĥíš çŕéàţóŕ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~~]';

  @override
  String get creatorsDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get creatorsDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get creatorsDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get creatorsDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
