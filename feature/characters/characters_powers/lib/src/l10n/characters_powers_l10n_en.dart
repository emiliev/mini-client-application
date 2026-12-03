// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_powers_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CharactersPowersL10nEn extends CharactersPowersL10n {
  CharactersPowersL10nEn([String locale = 'en']) : super(locale);

  @override
  String get charactersPowersTitle => 'Power';

  @override
  String get charactersPowersLoading => 'Loading the power';

  @override
  String get charactersPowersErrorTitle => 'The power could not be loaded';

  @override
  String get charactersPowersNotFoundTitle => 'Power not found';

  @override
  String get charactersPowersNotFoundMessage => 'This power does not exist.';

  @override
  String get charactersPowersFavouriteAdd => 'Add to favourites';

  @override
  String get charactersPowersFavouriteRemove => 'Remove from favourites';

  @override
  String get charactersPowersFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get charactersPowersFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class CharactersPowersL10nEnXa extends CharactersPowersL10nEn {
  CharactersPowersL10nEnXa(): super('en_XA');

  @override
  String get charactersPowersTitle => '[Póŵéŕ ~~]';

  @override
  String get charactersPowersLoading => '[Ļóàðíñĝ ţĥé þóŵéŕ ~~~~~~~]';

  @override
  String get charactersPowersErrorTitle => '[Ţĥé þóŵéŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get charactersPowersNotFoundTitle => '[Póŵéŕ ñóţ fóúñð ~~~~~~]';

  @override
  String get charactersPowersNotFoundMessage => '[Ţĥíš þóŵéŕ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get charactersPowersFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get charactersPowersFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get charactersPowersFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get charactersPowersFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
