import 'package:discovery_explore/discovery_explore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_fixtures_characters/mc_fixtures_characters.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockDiscoveryExploreNavigator extends Mock
    implements DiscoveryExploreNavigator {}

final Expando<MockDiscoveryExploreNavigator> _navigators = Expando(
  'discovery_explore navigator',
);

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
MockDiscoveryExploreNavigator discoveryExploreNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

/// Every hand-over the feature asked the app for, in order (`team 300000`):
/// counted in all, unlike mocktail's verify, which forgets what it already
/// verified.
List<String> navigatorCalls() => _calls[McTestSession.current] ??= [];
final Expando<List<String>> _calls = Expando(
  'discovery_explore navigator calls',
);

MockDiscoveryExploreNavigator _newNavigator() {
  final navigator = MockDiscoveryExploreNavigator();
  when(() => navigator.openTeam(any())).thenAnswer(
    (i) => navigatorCalls().add(
      'team ${(i.positionalArguments.single as TeamId).value}',
    ),
  );
  when(() => navigator.openLocation(any())).thenAnswer(
    (i) => navigatorCalls().add(
      'location ${(i.positionalArguments.single as LocationId).value}',
    ),
  );
  when(() => navigator.openCreator(any())).thenAnswer(
    (i) => navigatorCalls().add(
      'creator ${(i.positionalArguments.single as CreatorId).value}',
    ),
  );
  return navigator;
}

/// The test root, once per test (unless an earlier step made it).
Future<void> ensureDiscoveryExploreContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
}

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget discoveryExploreTestHost(Widget flow, {AssetBundle? bundle}) =>
    McMediaScope(
      resolver: const BundledImageResolver(),
      child: DefaultAssetBundle(
        bundle: bundle ?? McFixtureAssetBundle(),
        child: flow,
      ),
    );

/// The flow as the app builds it, over the session's navigator mock.
Widget discoveryExploreFlowUnderTest() =>
    DiscoveryExploreFlow(navigator: discoveryExploreNavigator());

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

const discoveryExploreBodyKey = ValueKey<String>('discovery_explore.body');

/// The sections, by the name a scenario uses, in page order.
const List<String> discoveryExploreSections = [
  'teams',
  'locations',
  'creators',
];

ValueKey<String> sectionKey(String section) {
  expect(
    discoveryExploreSections,
    contains(section),
    reason: 'a discovery_explore section',
  );
  return ValueKey('discovery_explore.$section');
}

ValueKey<String> sectionPartKey(String section, String part) =>
    ValueKey('${sectionKey(section).value}.$part');

/// The page's own vertical scrollable.
Finder discoveryExploreBodyScrollable() => find
    .descendant(
      of: find.byKey(discoveryExploreBodyKey),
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
Future<void> scrollDiscoveryExploreToTop(WidgetTester tester) async {
  tester
      .state<ScrollableState>(discoveryExploreBodyScrollable())
      .position
      .jumpTo(0);
  await tester.pump();
}

/// Scrolls the page from the top until [finder] is built and on screen (a
/// lazy list builds only what is near the screen, F-0040 fact 6).
Future<void> scrollDiscoveryExploreUntilVisible(
  WidgetTester tester,
  Finder finder,
) async {
  await scrollDiscoveryExploreToTop(tester);
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: discoveryExploreBodyScrollable(),
  );
  await tester.pump();
}

/// The section headers' titles from the top of the page to its end, in the
/// order they appear (collected while scrolling down).
Future<List<String>> sectionTitlesInOrder(WidgetTester tester) async {
  await scrollDiscoveryExploreToTop(tester);
  final titles = <String>[];
  final position = tester
      .state<ScrollableState>(discoveryExploreBodyScrollable())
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
  await scrollDiscoveryExploreToTop(tester);
  return titles;
}

/// Scrolls the page to [section] (its header and the start of its content
/// on screen).
Future<void> scrollToSection(WidgetTester tester, String section) async {
  await letSectionsLand(tester);
  await scrollDiscoveryExploreUntilVisible(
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
  registerFallbackValue(const TeamId(0));
  registerFallbackValue(const LocationId(0));
  registerFallbackValue(const CreatorId(0));
  charactersFixtureSets.forEach(McFixtureSets.register);
  comicsFixtureSets.forEach(McFixtureSets.register);
}
