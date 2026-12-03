// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_collections/library_collections.dart';

import '../util/library_collections_env.dart';

/// Usage: I see the volume preview for {'Ashgrove Vol. 1'}
///
/// The preview shows [name] and its bundled art, and it is flow state, not a
/// pushed route:
/// - the flow state selects [name] (read through the flow's controller);
/// - the route is a `Page` the flow generated (a pushed route has plain
///   `RouteSettings`), named `preview`, with the volume's id as argument,
///   on the flow's navigator rather than the app's;
/// - the page is keyed by that id, so another selection gets a new page.
Future<void> iSeeTheVolumePreviewFor(
  WidgetTester tester,
  String name,
) async {
  final record = volumeTitled(name);
  final id = VolumeId(record.id);

  final selected = volumesFlowState(tester).preview;
  expect(selected?.id, id, reason: 'the flow state selects $name');
  expect(selected?.title, name);

  final title = find.byKey(volumePreviewTitleKey);
  expect(title, findsOneWidget, reason: 'the preview is open');
  expect(tester.widget<Text>(title).data, name);

  final page = tester.element(title);
  final route = ModalRoute.of(page)!;
  expect(
    route.settings,
    isA<Page<Object?>>(),
    reason: 'a flow page, not a pushed route',
  );
  expect(route.settings.name, 'preview');
  expect(route.settings.arguments, id);
  expect(
    Navigator.of(page),
    isNot(same(Navigator.of(page, rootNavigator: true))),
    reason: 'the preview is in the flow, not on the app navigator',
  );
  expect(
    find.byKey(ValueKey(id)),
    findsOneWidget,
    reason: 'the preview page is keyed by the selected id',
  );

  // The volume's own art in this preview's Scaffold.
  final art = find.descendant(
    of: find.descendant(
      of: find.ancestor(of: title, matching: find.byType(Scaffold)),
      matching: find.byKey(volumePreviewArtKey),
    ),
    matching: find.byType(Image),
  );
  expect(tester.widget<Image>(art).image, bundledArtFor(record.cover));
}
