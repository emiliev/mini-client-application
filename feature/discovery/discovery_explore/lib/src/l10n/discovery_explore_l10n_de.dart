// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_explore_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DiscoveryExploreL10nDe extends DiscoveryExploreL10n {
  DiscoveryExploreL10nDe([String locale = 'de']) : super(locale);

  @override
  String get discoveryExploreTitle => 'Entdecken';

  @override
  String discoveryExploreSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get discoveryExploreTeams => 'Teams';

  @override
  String get discoveryExploreTeamsError => 'Teams konnten nicht geladen werden.';

  @override
  String get discoveryExploreTeamsEmpty => 'Gerade keine Teams.';

  @override
  String get discoveryExploreLocations => 'Orte';

  @override
  String get discoveryExploreLocationsError => 'Orte konnten nicht geladen werden.';

  @override
  String get discoveryExploreLocationsEmpty => 'Gerade keine Orte.';

  @override
  String get discoveryExploreCreators => 'Kreative';

  @override
  String get discoveryExploreCreatorsError => 'Kreative konnten nicht geladen werden.';

  @override
  String get discoveryExploreCreatorsEmpty => 'Gerade keine Kreative.';
}
