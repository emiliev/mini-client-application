// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/characters_timeline_env.dart';

/// Usage: page {2} shows {'Remove from favourites'}
///
/// The text is on that page (`I open moment {id} on two pages`).
Future<void> pageShows(WidgetTester tester, int page, String text) async =>
    expect(
      find.descendant(
        of: find.byKey(momentPageKey(page)),
        matching: find.text(text),
      ),
      findsOneWidget,
      reason: 'page $page shows "$text"',
    );
