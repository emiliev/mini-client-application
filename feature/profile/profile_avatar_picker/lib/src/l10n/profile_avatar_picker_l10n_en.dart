// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_avatar_picker_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ProfileAvatarPickerL10nEn extends ProfileAvatarPickerL10n {
  ProfileAvatarPickerL10nEn([String locale = 'en']) : super(locale);

  @override
  String get profileAvatarPickerTitle => 'Avatar';

  @override
  String get profileAvatarPickerLoading => 'Loading the avatar';

  @override
  String get profileAvatarPickerErrorTitle => 'The avatar could not be loaded';

  @override
  String get profileAvatarPickerNotFoundTitle => 'Avatar not found';

  @override
  String get profileAvatarPickerNotFoundMessage => 'This avatar does not exist.';

  @override
  String get profileAvatarPickerFavouriteAdd => 'Add to favourites';

  @override
  String get profileAvatarPickerFavouriteRemove => 'Remove from favourites';

  @override
  String get profileAvatarPickerFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get profileAvatarPickerFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class ProfileAvatarPickerL10nEnXa extends ProfileAvatarPickerL10nEn {
  ProfileAvatarPickerL10nEnXa(): super('en_XA');

  @override
  String get profileAvatarPickerTitle => '[Àṽàţàŕ ~~~]';

  @override
  String get profileAvatarPickerLoading => '[Ļóàðíñĝ ţĥé àṽàţàŕ ~~~~~~~~]';

  @override
  String get profileAvatarPickerErrorTitle => '[Ţĥé àṽàţàŕ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get profileAvatarPickerNotFoundTitle => '[Àṽàţàŕ ñóţ fóúñð ~~~~~~~]';

  @override
  String get profileAvatarPickerNotFoundMessage => '[Ţĥíš àṽàţàŕ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get profileAvatarPickerFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get profileAvatarPickerFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get profileAvatarPickerFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get profileAvatarPickerFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
