// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/profile_overview_env.dart';

/// Usage: I tap {'Ada Ashdown'} in the {'creators'} section twice in quick succession
///
/// Two taps within one frame: both reach the widget, so both events reach
/// its bloc.
Future<void> iTapInTheSectionTwiceInQuickSuccession(
  WidgetTester tester,
  String text,
  String section,
) async {
  await letSectionsLand(tester);
  await tapIn(tester, section, find.text(text), times: 2);
}
