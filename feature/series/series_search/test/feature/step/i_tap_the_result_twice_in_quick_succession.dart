// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/series_search_env.dart';

/// Usage: I tap the result {'Lanternfall Annals'} twice in quick succession
///
/// Two taps on the row within one frame: both reach the row, so both open
/// events reach the bloc.
Future<void> iTapTheResultTwiceInQuickSuccession(
  WidgetTester tester,
  String title,
) => tapResult(tester, title, times: 2);
