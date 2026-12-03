// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_monitoring/mc_monitoring.dart';

/// The screen names of the flow's pages: their `McFlowPage` names, which
/// `AnalyticsFlowObserver` tracks. The first equals the app route's name,
/// so it is not tracked twice.
const String insightsReadingStatsScreen = 'insights_reading_stats';

/// A section reached `ready` for the first time in this visit.
const String insightsReadingStatsSectionViewedEvent =
    'insights_reading_stats_section_viewed';

/// An item was tapped.
const String insightsReadingStatsItemTappedEvent =
    'insights_reading_stats_item_tapped';

/// Where on the page something was seen or tapped: the analytics
/// `section` parameter.
enum InsightsReadingStatsSection {
  recent('recent'),
  downloads('downloads'),
  collection('collection');

  const InsightsReadingStatsSection(this.wireName);

  final String wireName;
}

/// What a tapped item leads to: the analytics `kind` parameter.
enum InsightsReadingStatsItemKind {
  visit('visit'),
  download('download'),
  volume('volume');

  const InsightsReadingStatsItemKind(this.wireName);

  final String wireName;
}

/// The analytics vocabulary over the blocs' pure-Dart port
/// (`AnalyticsTracker`, R15): event names and params are spelled once, here.
extension InsightsReadingStatsTracking on AnalyticsTracker {
  /// `insights_reading_stats_section_viewed` with `section`.
  void sectionViewed(InsightsReadingStatsSection section) => trackEvent(
    insightsReadingStatsSectionViewedEvent,
    {'section': section.wireName},
  );

  /// `insights_reading_stats_item_tapped` with `section`, `kind` and `id` (the target's id).
  void itemTapped(
    InsightsReadingStatsSection section,
    InsightsReadingStatsItemKind kind,
    String id,
  ) => trackEvent(insightsReadingStatsItemTappedEvent, {
    'section': section.wireName,
    'kind': kind.wireName,
    'id': id,
  });
}
