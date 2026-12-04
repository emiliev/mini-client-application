// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/favourites_probe.dart';

/// Usage: product {540018} is a favourite of {'reader@mini-client.test'}
///
/// The backend holds the favourite for that user: the write reached the
/// identity domain under their bearer.
Future<void> productIsAFavouriteOf(
  WidgetTester tester,
  int product,
  String email,
) async {
  final response = await favouritesProbe(tester, email, 'GET', product);
  expect(response.statusCode, 200, reason: 'product $product is a favourite');
}
