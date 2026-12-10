import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_collection_stats/library_collection_stats.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_fixtures_library/mc_fixtures_library.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockLibraryCollectionStatsNavigator extends Mock
    implements LibraryCollectionStatsNavigator {}

final Expando<MockLibraryCollectionStatsNavigator> _navigators = Expando(
  'library_collection_stats navigator',
);

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
MockLibraryCollectionStatsNavigator libraryCollectionStatsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

/// Every hand-over the feature asked the app for, in order (`team 300000`):
/// counted in all, unlike mocktail's verify, which forgets what it already
/// verified.
List<String> navigatorCalls() => _calls[McTestSession.current] ??= [];
final Expando<List<String>> _calls = Expando(
  'library_collection_stats navigator calls',
);

MockLibraryCollectionStatsNavigator _newNavigator() {
  final navigator = MockLibraryCollectionStatsNavigator();
  when(() => navigator.openVolume(any())).thenAnswer(
    (i) => navigatorCalls().add(
      'volume ${(i.positionalArguments.single as VolumeId).value}',
    ),
  );
  when(() => navigator.openShelf(any())).thenAnswer(
    (i) => navigatorCalls().add(
      'shelf ${(i.positionalArguments.single as ShelfId).value}',
    ),
  );
  when(() => navigator.openFavourite(any())).thenAnswer(
    (i) => navigatorCalls().add(
      'favourite ${(i.positionalArguments.single as FavouriteId).value}',
    ),
  );
  return navigator;
}

/// The test root, once per test (unless an earlier step made it).
Future<void> ensureLibraryCollectionStatsContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
}

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget libraryCollectionStatsTestHost(Widget flow, {AssetBundle? bundle}) =>
    McMediaScope(
      resolver: const BundledImageResolver(),
      child: DefaultAssetBundle(
        bundle: bundle ?? McFixtureAssetBundle(),
        child: flow,
      ),
    );

/// The flow as the app builds it, over the session's navigator mock.
Widget libraryCollectionStatsFlowUnderTest() =>
    LibraryCollectionStatsFlow(navigator: libraryCollectionStatsNavigator());

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

const libraryCollectionStatsBodyKey = ValueKey<String>(
  'library_collection_stats.body',
);

/// The sections, by the name a scenario uses, in page order.
const List<String> libraryCollectionStatsSections = [
  'owned',
  'shelves',
  'favourites',
];

ValueKey<String> sectionKey(String section) {
  expect(
    libraryCollectionStatsSections,
    contains(section),
    reason: 'a library_collection_stats section',
  );
  return ValueKey('library_collection_stats.$section');
}

ValueKey<String> sectionPartKey(String section, String part) =>
    ValueKey('${sectionKey(section).value}.$part');

/// The page's own vertical scrollable.
Finder libraryCollectionStatsBodyScrollable() => find
    .descendant(
      of: find.byKey(libraryCollectionStatsBodyKey),
      matching: find.byType(Scrollable),
    )
    .first;

/// Lets answers that are on their way land: zero-delay timers (Dio) and a
/// few frames, without settling (a refresh control or a hold may keep the
/// screen busy).
Future<void> letSectionsLand(WidgetTester tester) async {
  await tester.pump(Duration.zero);
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Back to the top of the page.
Future<void> scrollLibraryCollectionStatsToTop(WidgetTester tester) async {
  tester
      .state<ScrollableState>(libraryCollectionStatsBodyScrollable())
      .position
      .jumpTo(0);
  await tester.pump();
}

/// Scrolls the page from the top until [finder] is built and on screen (a
/// lazy list builds only what is near the screen, F-0040 fact 6).
Future<void> scrollLibraryCollectionStatsUntilVisible(
  WidgetTester tester,
  Finder finder,
) async {
  await scrollLibraryCollectionStatsToTop(tester);
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: libraryCollectionStatsBodyScrollable(),
  );
  await tester.pump();
}

/// The section headers' titles from the top of the page to its end, in the
/// order they appear (collected while scrolling down).
Future<List<String>> sectionTitlesInOrder(WidgetTester tester) async {
  await scrollLibraryCollectionStatsToTop(tester);
  final titles = <String>[];
  final position = tester
      .state<ScrollableState>(libraryCollectionStatsBodyScrollable())
      .position;
  for (var step = 0; step < 50; step++) {
    final shown = [
      for (final element in find.byType(McSectionHeader).evaluate())
        (
          title: (element.widget as McSectionHeader).title,
          y: tester.getTopLeft(find.byWidget(element.widget)).dy,
        ),
    ]..sort((a, b) => a.y.compareTo(b.y));
    for (final header in shown) {
      if (!titles.contains(header.title)) {
        titles.add(header.title);
      }
    }
    if (position.pixels >= position.maxScrollExtent) {
      break;
    }
    position.jumpTo(
      (position.pixels + 300).clamp(0, position.maxScrollExtent),
    );
    await tester.pump();
  }
  await scrollLibraryCollectionStatsToTop(tester);
  return titles;
}

/// Scrolls the page to [section] (its header and the start of its content
/// on screen).
Future<void> scrollToSection(WidgetTester tester, String section) async {
  await letSectionsLand(tester);
  await scrollLibraryCollectionStatsUntilVisible(
    tester,
    find.byKey(sectionKey(section)),
  );
  await tester.ensureVisible(find.byKey(sectionKey(section)));
  await tester.pump();
}

/// The horizontal scrollable of [section]'s carousel.
Finder carouselScrollable(String section) => find
    .descendant(
      of: find.byKey(sectionPartKey(section, 'content')),
      matching: find.byType(Scrollable),
    )
    .first;

/// Scrolls the page to [section] and taps [target] inside it, [times]
/// times, [between] of fake time apart (zero: within one frame). An item of
/// the carousel is scrolled into view sideways.
Future<void> tapIn(
  WidgetTester tester,
  String section,
  Finder target, {
  int times = 1,
  Duration between = Duration.zero,
}) async {
  final scoped = find.descendant(
    of: find.byKey(sectionKey(section)),
    matching: target,
  );
  await scrollToSection(tester, section);
  if (scoped.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      scoped,
      120,
      scrollable: carouselScrollable(section),
    );
  }
  await tester.ensureVisible(scoped.first);
  await tester.pump();
  expect(scoped.hitTestable(), findsWidgets, reason: 'a tappable target');
  for (var i = 0; i < times; i++) {
    if (i > 0 && between > Duration.zero) {
      await tester.pump(between);
    }
    await tester.tap(scoped.hitTestable().first);
  }
  await mcSettle(tester);
}

/// Text with its non-breaking and narrow spaces as plain ones.
String plainSpaces(String text) => text.replaceAll(RegExp('[  ]'), ' ');

/// The shared Retry label in the running test's locale (`mc_l10n_core`).
String retryLabel(WidgetTester tester) =>
    McL10nCoreL10n.of(tester.element(find.byType(Scaffold).first)).commonRetry;

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  // `any()` for the navigator's argument types (ints at run time).
  registerFallbackValue(const VolumeId(0));
  registerFallbackValue(const ShelfId(0));
  registerFallbackValue(const FavouriteId(0));
  libraryFixtureSets.forEach(McFixtureSets.register);
}
