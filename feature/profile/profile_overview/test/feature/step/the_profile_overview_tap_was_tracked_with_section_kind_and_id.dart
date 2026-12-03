// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';

/// Usage: the profile overview tap was tracked with section {'creators'}, kind {'creator'} and id {'320000'}
///
/// `store_item_tapped` with exactly these params, through the generic
/// T-0053 step (`the analytics event {name} was tracked with`); this step
/// only builds its table, so a Scenario Outline can fill it.
Future<void> theProfileOverviewTapWasTrackedWithSectionKindAndId(
  WidgetTester tester,
  String section,
  String kind,
  String id,
) => theAnalyticsEventWasTrackedWith(
  tester,
  'profile_overview_item_tapped',
  DataTable([
    const ['key', 'json'],
    ['section', '"$section"'],
    ['kind', '"$kind"'],
    ['id', '"$id"'],
  ]),
);
