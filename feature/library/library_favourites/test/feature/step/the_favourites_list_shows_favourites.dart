// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_favourites_env.dart';

/// Usage: the favourites list shows {40} favourites
///
/// The grid's item count: every loaded favourite, on screen or not.
Future<void> theFavouritesListShowsFavourites(
  WidgetTester tester,
  int count,
) async => expect(favouritesShown(tester), count);
