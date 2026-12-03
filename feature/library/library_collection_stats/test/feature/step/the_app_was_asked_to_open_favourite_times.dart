import 'package:flutter_test/flutter_test.dart';

import '../util/library_collection_stats_env.dart';

/// Usage: the app was asked to open favourite {460000} {1} times
///
/// `openFavourite` was called exactly [count] times in all with that
/// favourite, and with no other favourite.
Future<void> theAppWasAskedToOpenFavouriteTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('favourite '));
  expect(
    calls,
    List.filled(count, 'favourite $id'),
    reason: 'favourites opened',
  );
}
