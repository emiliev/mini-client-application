// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_roster_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TeamsRosterL10nEn extends TeamsRosterL10n {
  TeamsRosterL10nEn([String locale = 'en']) : super(locale);

  @override
  String get teamsRosterTitle => 'Roster';

  @override
  String get teamsRosterLoading => 'Loading the team';

  @override
  String get teamsRosterErrorTitle => 'The team could not be loaded';

  @override
  String get teamsRosterNotFoundTitle => 'Team not found';

  @override
  String get teamsRosterNotFoundMessage => 'This team does not exist.';

  @override
  String get teamsRosterFavouriteAdd => 'Add to favourites';

  @override
  String get teamsRosterFavouriteRemove => 'Remove from favourites';

  @override
  String get teamsRosterFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get teamsRosterFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class TeamsRosterL10nEnXa extends TeamsRosterL10nEn {
  TeamsRosterL10nEnXa(): super('en_XA');

  @override
  String get teamsRosterTitle => '[Róšţéŕ ~~~]';

  @override
  String get teamsRosterLoading => '[Ļóàðíñĝ ţĥé ţéàɱ ~~~~~~~]';

  @override
  String get teamsRosterErrorTitle => '[Ţĥé ţéàɱ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get teamsRosterNotFoundTitle => '[Ţéàɱ ñóţ fóúñð ~~~~~~]';

  @override
  String get teamsRosterNotFoundMessage => '[Ţĥíš ţéàɱ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~]';

  @override
  String get teamsRosterFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get teamsRosterFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get teamsRosterFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get teamsRosterFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
