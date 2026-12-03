// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoriesDetailsL10nEn extends StoriesDetailsL10n {
  StoriesDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storiesDetailsTitle => 'Story';

  @override
  String get storiesDetailsLoading => 'Loading the story';

  @override
  String get storiesDetailsErrorTitle => 'The story could not be loaded';

  @override
  String get storiesDetailsNotFoundTitle => 'Story not found';

  @override
  String get storiesDetailsNotFoundMessage => 'This story does not exist.';

  @override
  String get storiesDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get storiesDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get storiesDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get storiesDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class StoriesDetailsL10nEnXa extends StoriesDetailsL10nEn {
  StoriesDetailsL10nEnXa(): super('en_XA');

  @override
  String get storiesDetailsTitle => '[Šţóŕý ~~]';

  @override
  String get storiesDetailsLoading => '[Ļóàðíñĝ ţĥé šţóŕý ~~~~~~~]';

  @override
  String get storiesDetailsErrorTitle => '[Ţĥé šţóŕý çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get storiesDetailsNotFoundTitle => '[Šţóŕý ñóţ fóúñð ~~~~~~]';

  @override
  String get storiesDetailsNotFoundMessage => '[Ţĥíš šţóŕý ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get storiesDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get storiesDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get storiesDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get storiesDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
