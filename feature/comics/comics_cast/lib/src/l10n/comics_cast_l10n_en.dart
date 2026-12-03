// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_cast_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsCastL10nEn extends ComicsCastL10n {
  ComicsCastL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsCastTitle => 'Cast';

  @override
  String get comicsCastLoading => 'Loading the issue';

  @override
  String get comicsCastErrorTitle => 'The issue could not be loaded';

  @override
  String get comicsCastNotFoundTitle => 'Issue not found';

  @override
  String get comicsCastNotFoundMessage => 'This issue does not exist.';

  @override
  String get comicsCastFavouriteAdd => 'Add to favourites';

  @override
  String get comicsCastFavouriteRemove => 'Remove from favourites';

  @override
  String get comicsCastFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get comicsCastFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class ComicsCastL10nEnXa extends ComicsCastL10nEn {
  ComicsCastL10nEnXa(): super('en_XA');

  @override
  String get comicsCastTitle => '[Çàšţ ~~]';

  @override
  String get comicsCastLoading => '[Ļóàðíñĝ ţĥé íššúé ~~~~~~~]';

  @override
  String get comicsCastErrorTitle => '[Ţĥé íššúé çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get comicsCastNotFoundTitle => '[Íššúé ñóţ fóúñð ~~~~~~]';

  @override
  String get comicsCastNotFoundMessage => '[Ţĥíš íššúé ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get comicsCastFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get comicsCastFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get comicsCastFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get comicsCastFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
