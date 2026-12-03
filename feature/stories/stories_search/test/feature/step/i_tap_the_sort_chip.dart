// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/stories_search_env.dart';

/// Usage: I tap the sort chip {'Title Z–A'}
///
/// Taps the sort chip [label], scrolling the chips until it is on screen.
Future<void> iTapTheSortChip(WidgetTester tester, String label) =>
    tapChip(tester, searchSortKey, label);
