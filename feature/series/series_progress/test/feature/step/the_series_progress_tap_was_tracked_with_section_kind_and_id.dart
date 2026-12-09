// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/data_table.dart';

/// Usage: the series progress tap was tracked with section {'continue_reading'}, kind {'issue'} and id {'390000'}
///
/// `store_item_tapped` with exactly these params, through the generic
/// T-0053 step (`the analytics event {name} was tracked with`); this step
/// only builds its table, so a Scenario Outline can fill it.
Future<void> theSeriesProgressTapWasTrackedWithSectionKindAndId(
  WidgetTester tester,
  String section,
  String kind,
  String id,
) => theAnalyticsEventWasTrackedWith(
  tester,
  'series_progress_item_tapped',
  DataTable([
    const ['key', 'json'],
    ['section', '"$section"'],
    ['kind', '"$kind"'],
    ['id', '"$id"'],
  ]),
);
