// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SeriesDetailsL10nEn extends SeriesDetailsL10n {
  SeriesDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get seriesDetailsTitle => 'Series';

  @override
  String get seriesDetailsLoading => 'Loading the run';

  @override
  String get seriesDetailsErrorTitle => 'The run could not be loaded';

  @override
  String get seriesDetailsNotFoundTitle => 'Run not found';

  @override
  String get seriesDetailsNotFoundMessage => 'This run does not exist.';

  @override
  String get seriesDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get seriesDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get seriesDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get seriesDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class SeriesDetailsL10nEnXa extends SeriesDetailsL10nEn {
  SeriesDetailsL10nEnXa(): super('en_XA');

  @override
  String get seriesDetailsTitle => '[Šéŕíéš ~~~]';

  @override
  String get seriesDetailsLoading => '[Ļóàðíñĝ ţĥé ŕúñ ~~~~~~]';

  @override
  String get seriesDetailsErrorTitle => '[Ţĥé ŕúñ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get seriesDetailsNotFoundTitle => '[Rúñ ñóţ fóúñð ~~~~~~]';

  @override
  String get seriesDetailsNotFoundMessage => '[Ţĥíš ŕúñ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~]';

  @override
  String get seriesDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get seriesDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get seriesDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get seriesDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
