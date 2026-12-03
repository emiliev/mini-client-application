// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_credits_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsCreditsL10nEn extends ComicsCreditsL10n {
  ComicsCreditsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsCreditsTitle => 'Credits';

  @override
  String get comicsCreditsLoading => 'Loading the issue';

  @override
  String get comicsCreditsErrorTitle => 'The issue could not be loaded';

  @override
  String get comicsCreditsNotFoundTitle => 'Issue not found';

  @override
  String get comicsCreditsNotFoundMessage => 'This issue does not exist.';

  @override
  String get comicsCreditsFavouriteAdd => 'Add to favourites';

  @override
  String get comicsCreditsFavouriteRemove => 'Remove from favourites';

  @override
  String get comicsCreditsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get comicsCreditsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class ComicsCreditsL10nEnXa extends ComicsCreditsL10nEn {
  ComicsCreditsL10nEnXa(): super('en_XA');

  @override
  String get comicsCreditsTitle => '[Çŕéðíţš ~~~]';

  @override
  String get comicsCreditsLoading => '[Ļóàðíñĝ ţĥé íššúé ~~~~~~~]';

  @override
  String get comicsCreditsErrorTitle => '[Ţĥé íššúé çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get comicsCreditsNotFoundTitle => '[Íššúé ñóţ fóúñð ~~~~~~]';

  @override
  String get comicsCreditsNotFoundMessage => '[Ţĥíš íššúé ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get comicsCreditsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get comicsCreditsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get comicsCreditsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get comicsCreditsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
