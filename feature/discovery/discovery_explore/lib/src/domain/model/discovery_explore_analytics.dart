// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_monitoring/mc_monitoring.dart';

/// The screen names of the flow's pages: their `McFlowPage` names, which
/// `AnalyticsFlowObserver` tracks. The first equals the app route's name,
/// so it is not tracked twice.
const String discoveryExploreScreen = 'discovery_explore';

/// A section reached `ready` for the first time in this visit.
const String discoveryExploreSectionViewedEvent =
    'discovery_explore_section_viewed';

/// An item was tapped.
const String discoveryExploreItemTappedEvent = 'discovery_explore_item_tapped';

/// Where on the page something was seen or tapped: the analytics
/// `section` parameter.
enum DiscoveryExploreSection {
  teams('teams'),
  locations('locations'),
  creators('creators');

  const DiscoveryExploreSection(this.wireName);

  final String wireName;
}

/// What a tapped item leads to: the analytics `kind` parameter.
enum DiscoveryExploreItemKind {
  team('team'),
  location('location'),
  creator('creator');

  const DiscoveryExploreItemKind(this.wireName);

  final String wireName;
}

/// The analytics vocabulary over the blocs' pure-Dart port
/// (`AnalyticsTracker`, R15): event names and params are spelled once, here.
extension DiscoveryExploreTracking on AnalyticsTracker {
  /// `discovery_explore_section_viewed` with `section`.
  void sectionViewed(DiscoveryExploreSection section) => trackEvent(
    discoveryExploreSectionViewedEvent,
    {'section': section.wireName},
  );

  /// `discovery_explore_item_tapped` with `section`, `kind` and `id` (the target's id).
  void itemTapped(
    DiscoveryExploreSection section,
    DiscoveryExploreItemKind kind,
    String id,
  ) => trackEvent(discoveryExploreItemTappedEvent, {
    'section': section.wireName,
    'kind': kind.wireName,
    'id': id,
  });
}
