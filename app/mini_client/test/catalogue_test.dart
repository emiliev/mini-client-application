// T-0074 (P2-08 AC1): every generated flow is reachable from the catalogue
// route. The test reads `catalogueEntries`, which `mcgen wire` writes, so a
// tree with a new generated flow (the T-0074-AC3 probe) checks that flow
// with no change here.
import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mini_client/src/mini_client_app.dart';

const _config =
    '{"env":"e2e","backend":{"seed":42,"latencyMs":0,"scenario":"happy"},'
    '"apiBaseUrl":"https://mock.mini-client.invalid/","build":"1"}';

const _home = Key('home.placeholder');

void main() {
  late Directory storage;

  setUp(() async {
    await resetDIContainer();
    storage = Directory.systemTemp.createTempSync('catalogue_test');
  });

  tearDown(() async {
    await resetDIContainer();
    storage.deleteSync(recursive: true);
  });

  /// The real app (every wiring, the app's mock domains), opened on [link].
  Future<GoRouter> boot(WidgetTester tester, String link) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = mcReferenceSurface;
    addTearDown(tester.view.reset);
    final links = PendingLinks.install(tester.binding);
    addTearDown(links.detach);
    links.offer(link);
    await tester.pumpWidget(
      DefaultAssetBundle(
        bundle: McFixtureAssetBundle(),
        child: MiniClientApp(
          links: links,
          initializers: (routerRef) => rootInitializers(
            config: () async => _config,
            storageDirectory: storage,
            monitoringSinks: [InMemorySink()],
            mockDomains: appMockDomains,
            routerRef: routerRef,
            wirings: wiringInitializers,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pumpAndSettle();
    return GoRouter.of(tester.element(find.byType(Navigator).first));
  }

  /// Scrolls the catalogue's list until [module]'s tile is built and on
  /// screen: with more entries than a screen holds, the lazy list builds only
  /// what is near it (T-0087 wave 2, 29 entries).
  Future<void> showTile(WidgetTester tester, String module) async {
    await tester.scrollUntilVisible(
      find.byKey(catalogueEntryKey(module)),
      200,
      scrollable: find
          .descendant(
            of: find.byType(CataloguePage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
  }

  mcTestWidgets('T-0074-AC3 a link opens the catalogue with home under it, '
      'listing every generated flow', (tester) async {
    final router = await boot(tester, AppLocations.catalogue);

    expect(router.state.uri.toString(), AppLocations.catalogue);
    expect(find.text('Catalogue'), findsOneWidget);
    if (catalogueEntries.isEmpty) {
      expect(find.byKey(catalogueEmptyKey), findsOneWidget);
    }
    for (final e in catalogueEntries) {
      await showTile(tester, e.module);
      expect(find.byKey(catalogueEntryKey(e.module)), findsOneWidget);
    }
    expect(router.canPop(), isTrue, reason: 'nested under home (T-0049)');
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(_home), findsOneWidget);
    expect(
      find.text('Catalogue'),
      findsNothing,
      reason: 'home has no catalogue entry point',
    );
  });

  for (final e in catalogueEntries.where((e) => e.location == null)) {
    mcTestWidgets('T-0074-AC3 the catalogue lists ${e.module} as not wired, '
        'with the reason, and does not open it', (tester) async {
      await boot(tester, AppLocations.catalogue);
      await showTile(tester, e.module);

      final tile = tester.widget<ListTile>(
        find.byKey(catalogueEntryKey(e.module)),
      );
      expect(tile.enabled, isFalse);
      expect(tile.onTap, isNull);
      expect(find.text(e.note!), findsOneWidget);
    });
  }

  for (final e in catalogueEntries.where((e) => e.location != null)) {
    mcTestWidgets('T-0074-AC3 the catalogue opens ${e.module} at its route, '
        'and Back returns to the catalogue', (tester) async {
      final router = await boot(tester, AppLocations.catalogue);
      final location = e.location!;
      await showTile(tester, e.module);

      await tester.tap(find.byKey(catalogueEntryKey(e.module)));
      await tester.pumpAndSettle();

      if (SignInGuard.isProtectedLocation(Uri.parse(location))) {
        // Signed out, a protected flow asks for sign-in first (F-0066).
        expect(router.state.uri.path, '/auth/sign-in');
      } else {
        expect(router.state.uri.toString(), location);
        expect(router.state.name, e.module, reason: 'its own typed route');
      }
      expect(find.byKey(catalogueEntryKey(e.module)), findsNothing);
      expect(tester.takeException(), isNull);

      router.pop();
      await tester.pumpAndSettle();
      await showTile(tester, e.module);
      expect(find.byKey(catalogueEntryKey(e.module)), findsOneWidget);
    });
  }

  mcTestWidgets('T-0074-AC3 a catalogue tile pushes its location, and Back '
      'returns to the catalogue; an unwired one does nothing', (tester) async {
    const entry = CatalogueEntry(module: 'some_flow', location: '/some-flow');
    const unwired = CatalogueEntry(
      module: 'later_flow',
      note: 'not wired: no route yet',
    );
    final router = GoRouter(
      initialLocation: '/catalogue',
      routes: [
        GoRoute(
          path: '/catalogue',
          builder: (context, state) =>
              const CataloguePage(entries: [entry, unwired]),
        ),
        GoRoute(
          path: '/some-flow',
          name: 'some_flow',
          builder: (context, state) => const Text('some flow'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    expect(find.text('/some-flow'), findsOneWidget);
    expect(find.text('not wired: no route yet'), findsOneWidget);
    await tester.tap(find.byKey(catalogueEntryKey('later_flow')));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/catalogue', reason: 'an unwired tile');
    await tester.tap(find.byKey(catalogueEntryKey('some_flow')));
    await tester.pumpAndSettle();
    expect(find.text('some flow'), findsOneWidget);
    expect(router.state.name, 'some_flow');

    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(catalogueEntryKey('some_flow')), findsOneWidget);
  });
}
