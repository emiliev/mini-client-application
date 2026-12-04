// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_explore_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DiscoveryExploreL10nEn extends DiscoveryExploreL10n {
  DiscoveryExploreL10nEn([String locale = 'en']) : super(locale);

  @override
  String get discoveryExploreTitle => 'Explore';

  @override
  String discoveryExploreSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get discoveryExploreTeams => 'Teams';

  @override
  String get discoveryExploreTeamsError => 'The teams could not be loaded.';

  @override
  String get discoveryExploreTeamsEmpty => 'No teams right now.';

  @override
  String get discoveryExploreLocations => 'Locations';

  @override
  String get discoveryExploreLocationsError => 'The locations could not be loaded.';

  @override
  String get discoveryExploreLocationsEmpty => 'No locations right now.';

  @override
  String get discoveryExploreCreators => 'Creators';

  @override
  String get discoveryExploreCreatorsError => 'The creators could not be loaded.';

  @override
  String get discoveryExploreCreatorsEmpty => 'No creators right now.';
}

/// The translations for English (`en_XA`).
class DiscoveryExploreL10nEnXa extends DiscoveryExploreL10nEn {
  DiscoveryExploreL10nEnXa(): super('en_XA');

  @override
  String get discoveryExploreTitle => '[Éẋþļóŕé ~~~]';

  @override
  String discoveryExploreSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~~~~]';
  }

  @override
  String get discoveryExploreTeams => '[Ţéàɱš ~~]';

  @override
  String get discoveryExploreTeamsError => '[Ţĥé ţéàɱš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~]';

  @override
  String get discoveryExploreTeamsEmpty => '[Ñó ţéàɱš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get discoveryExploreLocations => '[Ļóçàţíóñš ~~~~]';

  @override
  String get discoveryExploreLocationsError => '[Ţĥé ļóçàţíóñš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get discoveryExploreLocationsEmpty => '[Ñó ļóçàţíóñš ŕíĝĥţ ñóŵ. ~~~~~~~~~~]';

  @override
  String get discoveryExploreCreators => '[Çŕéàţóŕš ~~~~]';

  @override
  String get discoveryExploreCreatorsError => '[Ţĥé çŕéàţóŕš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get discoveryExploreCreatorsEmpty => '[Ñó çŕéàţóŕš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';
}
