// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:library_favourites/library_favourites.dart';
import 'package:mocktail/mocktail.dart';

import '../util/library_favourites_env.dart';

/// Usage: the app was asked to open favourite {'Amber Legend'}
///
/// The navigator contract: `openFavourite` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenFavourite(
  WidgetTester tester,
  String title,
) async {
  final navigator = favouritesNavigator();
  final id = FavouriteId(favouriteTitled(title).id);
  verify(() => navigator.openFavourite(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
