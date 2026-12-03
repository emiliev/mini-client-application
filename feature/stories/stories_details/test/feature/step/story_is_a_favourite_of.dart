// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/favourites_probe.dart';

/// Usage: story {430027} is a favourite of {'reader@mini-client.test'}
///
/// The backend holds the favourite for that user: the write reached the
/// identity domain under their bearer.
Future<void> storyIsAFavouriteOf(
  WidgetTester tester,
  int story,
  String email,
) async {
  final response = await favouritesProbe(tester, email, 'GET', story);
  expect(response.statusCode, 200, reason: 'story $story is a favourite');
}
