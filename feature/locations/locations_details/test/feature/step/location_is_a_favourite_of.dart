// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/favourites_probe.dart';

/// Usage: location {310026} is a favourite of {'collector@mini-client.test'}
///
/// The backend holds the favourite for that user: the write reached the
/// identity domain under their bearer.
Future<void> locationIsAFavouriteOf(
  WidgetTester tester,
  int location,
  String email,
) async {
  final response = await favouritesProbe(tester, email, 'GET', location);
  expect(response.statusCode, 200, reason: 'location $location is a favourite');
}
