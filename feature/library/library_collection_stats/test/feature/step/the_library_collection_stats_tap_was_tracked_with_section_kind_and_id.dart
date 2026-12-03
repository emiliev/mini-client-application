// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';

/// Usage: the library collection stats tap was tracked with section {'favourites'}, kind {'favourite'} and id {'460000'}
///
/// `store_item_tapped` with exactly these params, through the generic
/// T-0053 step (`the analytics event {name} was tracked with`); this step
/// only builds its table, so a Scenario Outline can fill it.
Future<void> theLibraryCollectionStatsTapWasTrackedWithSectionKindAndId(
  WidgetTester tester,
  String section,
  String kind,
  String id,
) => theAnalyticsEventWasTrackedWith(
  tester,
  'library_collection_stats_item_tapped',
  DataTable([
    const ['key', 'json'],
    ['section', '"$section"'],
    ['kind', '"$kind"'],
    ['id', '"$id"'],
  ]),
);
