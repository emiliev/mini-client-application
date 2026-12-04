// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/favourites_probe.dart';

/// Usage: purchase {550008} is a favourite of {'collector@mini-client.test'}
///
/// The backend holds the favourite for that user: the write reached the
/// identity domain under their bearer.
Future<void> purchaseIsAFavouriteOf(
  WidgetTester tester,
  int purchase,
  String email,
) async {
  final response = await favouritesProbe(tester, email, 'GET', purchase);
  expect(response.statusCode, 200, reason: 'purchase $purchase is a favourite');
}
