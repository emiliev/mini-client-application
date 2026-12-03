// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_monitoring/mc_monitoring.dart';

/// The screen names of the flow's pages: their `McFlowPage` names, which
/// `AnalyticsFlowObserver` tracks. The first equals the app route's name,
/// so it is not tracked twice.
const String profileOverviewScreen = 'profile_overview';

/// A section reached `ready` for the first time in this visit.
const String profileOverviewSectionViewedEvent =
    'profile_overview_section_viewed';

/// An item was tapped.
const String profileOverviewItemTappedEvent = 'profile_overview_item_tapped';

/// Where on the page something was seen or tapped: the analytics
/// `section` parameter.
enum ProfileOverviewSection {
  teams('teams'),
  places('places'),
  creators('creators');

  const ProfileOverviewSection(this.wireName);

  final String wireName;
}

/// What a tapped item leads to: the analytics `kind` parameter.
enum ProfileOverviewItemKind {
  team('team'),
  location('location'),
  creator('creator');

  const ProfileOverviewItemKind(this.wireName);

  final String wireName;
}

/// The analytics vocabulary over the blocs' pure-Dart port
/// (`AnalyticsTracker`, R15): event names and params are spelled once, here.
extension ProfileOverviewTracking on AnalyticsTracker {
  /// `profile_overview_section_viewed` with `section`.
  void sectionViewed(ProfileOverviewSection section) => trackEvent(
    profileOverviewSectionViewedEvent,
    {'section': section.wireName},
  );

  /// `profile_overview_item_tapped` with `section`, `kind` and `id` (the target's id).
  void itemTapped(
    ProfileOverviewSection section,
    ProfileOverviewItemKind kind,
    String id,
  ) => trackEvent(profileOverviewItemTappedEvent, {
    'section': section.wireName,
    'kind': kind.wireName,
    'id': id,
  });
}
