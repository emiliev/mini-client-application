// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_monitoring/mc_monitoring.dart';

/// The screen names of the flow's pages: their `McFlowPage` names, which
/// `AnalyticsFlowObserver` tracks. The first equals the app route's name,
/// so it is not tracked twice.
const String libraryCollectionStatsScreen = 'library_collection_stats';

/// A section reached `ready` for the first time in this visit.
const String libraryCollectionStatsSectionViewedEvent =
    'library_collection_stats_section_viewed';

/// An item was tapped.
const String libraryCollectionStatsItemTappedEvent =
    'library_collection_stats_item_tapped';

/// Where on the page something was seen or tapped: the analytics
/// `section` parameter.
enum LibraryCollectionStatsSection {
  owned('owned'),
  shelves('shelves'),
  favourites('favourites');

  const LibraryCollectionStatsSection(this.wireName);

  final String wireName;
}

/// What a tapped item leads to: the analytics `kind` parameter.
enum LibraryCollectionStatsItemKind {
  volume('volume'),
  shelf('shelf'),
  favourite('favourite');

  const LibraryCollectionStatsItemKind(this.wireName);

  final String wireName;
}

/// The analytics vocabulary over the blocs' pure-Dart port
/// (`AnalyticsTracker`, R15): event names and params are spelled once, here.
extension LibraryCollectionStatsTracking on AnalyticsTracker {
  /// `library_collection_stats_section_viewed` with `section`.
  void sectionViewed(LibraryCollectionStatsSection section) => trackEvent(
    libraryCollectionStatsSectionViewedEvent,
    {'section': section.wireName},
  );

  /// `library_collection_stats_item_tapped` with `section`, `kind` and `id` (the target's id).
  void itemTapped(
    LibraryCollectionStatsSection section,
    LibraryCollectionStatsItemKind kind,
    String id,
  ) => trackEvent(libraryCollectionStatsItemTappedEvent, {
    'section': section.wireName,
    'kind': kind.wireName,
    'id': id,
  });
}
