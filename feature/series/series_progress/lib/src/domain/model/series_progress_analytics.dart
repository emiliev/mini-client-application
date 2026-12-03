// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_monitoring/mc_monitoring.dart';

/// The screen names of the flow's pages: their `McFlowPage` names, which
/// `AnalyticsFlowObserver` tracks. The first equals the app route's name,
/// so it is not tracked twice.
const String seriesProgressScreen = 'series_progress';

/// A section reached `ready` for the first time in this visit.
const String seriesProgressSectionViewedEvent =
    'series_progress_section_viewed';

/// An item was tapped.
const String seriesProgressItemTappedEvent = 'series_progress_item_tapped';

/// Where on the page something was seen or tapped: the analytics
/// `section` parameter.
enum SeriesProgressSection {
  continueReading('continue_reading'),
  following('following'),
  creators('creators');

  const SeriesProgressSection(this.wireName);

  final String wireName;
}

/// What a tapped item leads to: the analytics `kind` parameter.
enum SeriesProgressItemKind {
  issue('issue'),
  run('run'),
  creator('creator');

  const SeriesProgressItemKind(this.wireName);

  final String wireName;
}

/// The analytics vocabulary over the blocs' pure-Dart port
/// (`AnalyticsTracker`, R15): event names and params are spelled once, here.
extension SeriesProgressTracking on AnalyticsTracker {
  /// `series_progress_section_viewed` with `section`.
  void sectionViewed(SeriesProgressSection section) => trackEvent(
    seriesProgressSectionViewedEvent,
    {'section': section.wireName},
  );

  /// `series_progress_item_tapped` with `section`, `kind` and `id` (the target's id).
  void itemTapped(
    SeriesProgressSection section,
    SeriesProgressItemKind kind,
    String id,
  ) => trackEvent(seriesProgressItemTappedEvent, {
    'section': section.wireName,
    'kind': kind.wireName,
    'id': id,
  });
}
