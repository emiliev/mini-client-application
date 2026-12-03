// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_overview_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ProfileOverviewL10nEn extends ProfileOverviewL10n {
  ProfileOverviewL10nEn([String locale = 'en']) : super(locale);

  @override
  String get profileOverviewTitle => 'My profile';

  @override
  String profileOverviewSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get profileOverviewTeams => 'Favourite teams';

  @override
  String get profileOverviewTeamsError => 'The teams could not be loaded.';

  @override
  String get profileOverviewTeamsEmpty => 'No teams right now.';

  @override
  String get profileOverviewPlaces => 'Places visited';

  @override
  String get profileOverviewPlacesError => 'The locations could not be loaded.';

  @override
  String get profileOverviewPlacesEmpty => 'No locations right now.';

  @override
  String get profileOverviewCreators => 'Creators I follow';

  @override
  String get profileOverviewCreatorsError => 'The creators could not be loaded.';

  @override
  String get profileOverviewCreatorsEmpty => 'No creators right now.';
}

/// The translations for English (`en_XA`).
class ProfileOverviewL10nEnXa extends ProfileOverviewL10nEn {
  ProfileOverviewL10nEnXa(): super('en_XA');

  @override
  String get profileOverviewTitle => '[Mý þŕófíļé ~~~~]';

  @override
  String profileOverviewSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~~~~]';
  }

  @override
  String get profileOverviewTeams => '[Fàṽóúŕíţé ţéàɱš ~~~~~~]';

  @override
  String get profileOverviewTeamsError => '[Ţĥé ţéàɱš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~]';

  @override
  String get profileOverviewTeamsEmpty => '[Ñó ţéàɱš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get profileOverviewPlaces => '[Pļàçéš ṽíšíţéð ~~~~~~]';

  @override
  String get profileOverviewPlacesError => '[Ţĥé ļóçàţíóñš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get profileOverviewPlacesEmpty => '[Ñó ļóçàţíóñš ŕíĝĥţ ñóŵ. ~~~~~~~~~~]';

  @override
  String get profileOverviewCreators => '[Çŕéàţóŕš Í fóļļóŵ ~~~~~~~]';

  @override
  String get profileOverviewCreatorsError => '[Ţĥé çŕéàţóŕš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get profileOverviewCreatorsEmpty => '[Ñó çŕéàţóŕš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';
}
