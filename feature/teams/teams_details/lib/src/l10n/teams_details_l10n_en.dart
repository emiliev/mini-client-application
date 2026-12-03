// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TeamsDetailsL10nEn extends TeamsDetailsL10n {
  TeamsDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get teamsDetailsTitle => 'Team';

  @override
  String get teamsDetailsLoading => 'Loading the team';

  @override
  String get teamsDetailsErrorTitle => 'The team could not be loaded';

  @override
  String get teamsDetailsNotFoundTitle => 'Team not found';

  @override
  String get teamsDetailsNotFoundMessage => 'This team does not exist.';

  @override
  String get teamsDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get teamsDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get teamsDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get teamsDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class TeamsDetailsL10nEnXa extends TeamsDetailsL10nEn {
  TeamsDetailsL10nEnXa(): super('en_XA');

  @override
  String get teamsDetailsTitle => '[Ţéàɱ ~~]';

  @override
  String get teamsDetailsLoading => '[Ļóàðíñĝ ţĥé ţéàɱ ~~~~~~~]';

  @override
  String get teamsDetailsErrorTitle => '[Ţĥé ţéàɱ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get teamsDetailsNotFoundTitle => '[Ţéàɱ ñóţ fóúñð ~~~~~~]';

  @override
  String get teamsDetailsNotFoundMessage => '[Ţĥíš ţéàɱ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~]';

  @override
  String get teamsDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get teamsDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get teamsDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get teamsDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
