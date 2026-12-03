// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/favourites_probe.dart';

/// Usage: article {450054} is a favourite of {'collector@mini-client.test'}
///
/// The backend holds the favourite for that user: the write reached the
/// identity domain under their bearer.
Future<void> articleIsAFavouriteOf(
  WidgetTester tester,
  int article,
  String email,
) async {
  final response = await favouritesProbe(tester, email, 'GET', article);
  expect(response.statusCode, 200, reason: 'article $article is a favourite');
}
