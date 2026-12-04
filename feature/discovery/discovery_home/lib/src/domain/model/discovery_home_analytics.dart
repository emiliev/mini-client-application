// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_monitoring/mc_monitoring.dart';

/// The screen names of the flow's pages: their `McFlowPage` names, which
/// `AnalyticsFlowObserver` tracks. The first equals the app route's name,
/// so it is not tracked twice.
const String discoveryHomeScreen = 'discovery_home';

/// A section reached `ready` for the first time in this visit.
const String discoveryHomeSectionViewedEvent = 'discovery_home_section_viewed';

/// An item was tapped.
const String discoveryHomeItemTappedEvent = 'discovery_home_item_tapped';

/// Where on the page something was seen or tapped: the analytics
/// `section` parameter.
enum DiscoveryHomeSection {
  events('events'),
  issues('issues'),
  news('news');

  const DiscoveryHomeSection(this.wireName);

  final String wireName;
}

/// What a tapped item leads to: the analytics `kind` parameter.
enum DiscoveryHomeItemKind {
  event('event'),
  issue('issue'),
  article('article');

  const DiscoveryHomeItemKind(this.wireName);

  final String wireName;
}

/// The analytics vocabulary over the blocs' pure-Dart port
/// (`AnalyticsTracker`, R15): event names and params are spelled once, here.
extension DiscoveryHomeTracking on AnalyticsTracker {
  /// `discovery_home_section_viewed` with `section`.
  void sectionViewed(DiscoveryHomeSection section) => trackEvent(
    discoveryHomeSectionViewedEvent,
    {'section': section.wireName},
  );

  /// `discovery_home_item_tapped` with `section`, `kind` and `id` (the target's id).
  void itemTapped(
    DiscoveryHomeSection section,
    DiscoveryHomeItemKind kind,
    String id,
  ) => trackEvent(discoveryHomeItemTappedEvent, {
    'section': section.wireName,
    'kind': kind.wireName,
    'id': id,
  });
}
