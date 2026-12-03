// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_timeline_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CharactersTimelineL10nEn extends CharactersTimelineL10n {
  CharactersTimelineL10nEn([String locale = 'en']) : super(locale);

  @override
  String get charactersTimelineTitle => 'Key moment';

  @override
  String get charactersTimelineLoading => 'Loading the moment';

  @override
  String get charactersTimelineErrorTitle => 'The moment could not be loaded';

  @override
  String get charactersTimelineNotFoundTitle => 'Moment not found';

  @override
  String get charactersTimelineNotFoundMessage => 'This moment does not exist.';

  @override
  String get charactersTimelineFavouriteAdd => 'Add to favourites';

  @override
  String get charactersTimelineFavouriteRemove => 'Remove from favourites';

  @override
  String get charactersTimelineFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get charactersTimelineFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class CharactersTimelineL10nEnXa extends CharactersTimelineL10nEn {
  CharactersTimelineL10nEnXa(): super('en_XA');

  @override
  String get charactersTimelineTitle => '[Kéý ɱóɱéñţ ~~~~]';

  @override
  String get charactersTimelineLoading => '[Ļóàðíñĝ ţĥé ɱóɱéñţ ~~~~~~~~]';

  @override
  String get charactersTimelineErrorTitle => '[Ţĥé ɱóɱéñţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get charactersTimelineNotFoundTitle => '[Móɱéñţ ñóţ fóúñð ~~~~~~~]';

  @override
  String get charactersTimelineNotFoundMessage => '[Ţĥíš ɱóɱéñţ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get charactersTimelineFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get charactersTimelineFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get charactersTimelineFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get charactersTimelineFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
