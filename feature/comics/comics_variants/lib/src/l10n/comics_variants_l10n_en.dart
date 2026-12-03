// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_variants_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsVariantsL10nEn extends ComicsVariantsL10n {
  ComicsVariantsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsVariantsTitle => 'Variant covers';

  @override
  String get comicsVariantsLoading => 'Loading the issue';

  @override
  String get comicsVariantsErrorTitle => 'The issue could not be loaded';

  @override
  String get comicsVariantsNotFoundTitle => 'Issue not found';

  @override
  String get comicsVariantsNotFoundMessage => 'This issue does not exist.';

  @override
  String get comicsVariantsFavouriteAdd => 'Add to favourites';

  @override
  String get comicsVariantsFavouriteRemove => 'Remove from favourites';

  @override
  String get comicsVariantsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get comicsVariantsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class ComicsVariantsL10nEnXa extends ComicsVariantsL10nEn {
  ComicsVariantsL10nEnXa(): super('en_XA');

  @override
  String get comicsVariantsTitle => '[Vàŕíàñţ çóṽéŕš ~~~~~~]';

  @override
  String get comicsVariantsLoading => '[Ļóàðíñĝ ţĥé íššúé ~~~~~~~]';

  @override
  String get comicsVariantsErrorTitle => '[Ţĥé íššúé çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get comicsVariantsNotFoundTitle => '[Íššúé ñóţ fóúñð ~~~~~~]';

  @override
  String get comicsVariantsNotFoundMessage => '[Ţĥíš íššúé ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get comicsVariantsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get comicsVariantsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get comicsVariantsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get comicsVariantsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
