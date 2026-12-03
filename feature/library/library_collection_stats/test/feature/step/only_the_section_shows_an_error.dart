// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_collection_stats_env.dart';
import 'the_section_is_ready.dart';
import 'the_section_shows_its_error_with_retry.dart';

/// Usage: only the {'favourites'} section shows an error
///
/// That section shows its own error card with Retry, and every other
/// section of the collection_stats is ready (P1-21 AC6).
Future<void> onlyTheSectionShowsAnError(
  WidgetTester tester,
  String section,
) async {
  await theSectionShowsItsErrorWithRetry(tester, section);
  for (final other in libraryCollectionStatsSections.where(
    (s) => s != section,
  )) {
    await theSectionIsReady(tester, other);
  }
}
