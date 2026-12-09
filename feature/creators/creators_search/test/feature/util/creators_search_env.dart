import 'package:creators_search/creators_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_inputs/mc_ds_inputs.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_test_steps/storage_io.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class MockCreatorsSearchNavigator extends Mock
    implements CreatorsSearchNavigator {}

final Expando<MockCreatorsSearchNavigator> _navigators = Expando(
  'creators_search navigator',
);

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
MockCreatorsSearchNavigator searchNavigator() =>
    _navigators[McTestSession.current] ??= MockCreatorsSearchNavigator();

/// The feature's string keys (plan 05 §3.5: steps find by key, never by type
/// of a feature widget).
const searchFieldKey = ValueKey<String>('creators_search.field');
const searchResultsKey = ValueKey<String>('creators_search.results');
const searchSortKey = ValueKey<String>('creators_search.facets.sort');
const searchHistoryKey = ValueKey<String>('creators_search.history');
const String searchResultKeyPrefix = 'creators_search.result.';

/// Test-facing facts come from the fixture package (its CONTRACT.md), never
/// from feature code: the records of the default set, in `name` order.
final List<CreatorRecord> defaultRecords = creatorRecords;

/// How many creators one request asks for (`limit`).
const int searchPageSize = 20;

/// The creators whose name starts with [prefix] (any case), in the order
/// of the `orderBy` value [order]: what the backend answers, worked out here
/// from the fixture's records.
List<CreatorRecord> matchesOf(String prefix, {String order = 'name'}) {
  final lower = prefix.trim().toLowerCase();
  final matches = [
    for (final r in defaultRecords)
      if (r.name.toLowerCase().startsWith(lower)) r,
  ];
  return order.startsWith('-') ? matches.reversed.toList() : matches;
}

/// The record titled [title].
CreatorRecord creatorNamed(String title) =>
    defaultRecords.firstWhere((r) => r.name == title);

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget searchTestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget searchFlowUnderTest({String? initialQuery}) => CreatorsSearchFlow(
  navigator: searchNavigator(),
  initialQuery: initialQuery,
);

/// Lets real file I/O (the recent searches on `mc_storage`) complete, then
/// settles: a `testWidgets` body runs on fake time, and a real read or write
/// finishes only once real time passes (F-0038 fact 1). Settles with
/// `mcSettle`, so a hold set earlier keeps its spinner.
Future<void> letStorageFinish(WidgetTester tester) async {
  await mcFinishStorageIo(tester);
  await mcSettle(tester);
}

/// Opens a new search flow (a new flow instance: the previous one, if any,
/// is unmounted first) and lets it read the recent searches.
Future<void> openSearch(
  WidgetTester tester, {
  String? initialQuery,
  bool wait = true,
}) async {
  if (McTestSession.current.containerInitialized) {
    await tester.pumpWidget(const SizedBox.shrink());
  }
  await initFlow(
    tester,
    () => searchTestHost(searchFlowUnderTest(initialQuery: initialQuery)),
  );
  if (wait) {
    await letStorageFinish(tester);
  } else {
    // No fake time passes (zero-delay timers, as Dio's, still run) and no
    // real I/O completes: the history read is still on its way, and
    // whatever the flow sent at once has been sent.
    await tester.pump(Duration.zero);
  }
}

/// The one search field.
Finder searchField() => find.descendant(
  of: find.byKey(searchFieldKey),
  matching: find.byType(EditableText),
);

/// The results list's scrollable.
Finder resultsScrollable() => find
    .descendant(
      of: find.byKey(searchResultsKey),
      matching: find.byType(Scrollable),
    )
    .first;

ScrollPosition resultsPosition(WidgetTester tester) =>
    tester.state<ScrollableState>(resultsScrollable()).position;

/// A page is on its way (the list's footer spinner).
bool morePagesLoading() => find
    .descendant(
      of: find.byKey(searchResultsKey),
      matching: find.byType(McLoading),
    )
    .evaluate()
    .isNotEmpty;

/// One result row as the screen shows it.
typedef ShownResult = ({int id, String title, ImageProvider? art});

final RegExp _resultKey = RegExp(r'^creators_search\.result\.(\d+)$');

/// The result rows, top to bottom: scrolls the list from its start and reads
/// each row once (rows below the fold are built only when they come near the
/// screen). With [atLeast], stops once that many were seen; without, scrolls
/// to the very end, which loads every page.
Future<List<ShownResult>> shownResults(
  WidgetTester tester, {
  int? atLeast,
}) async {
  expect(find.byKey(searchResultsKey), findsOneWidget, reason: 'results show');
  resultsPosition(tester).jumpTo(0);
  await tester.pump();
  final seen = <int, ({double dy, ShownResult row})>{};
  while (true) {
    final position = resultsPosition(tester);
    for (final element
        in find
            .descendant(
              of: find.byKey(searchResultsKey),
              matching: find.byWidgetPredicate(
                (w) => w is ListTile && w.key is ValueKey<String>,
              ),
            )
            .evaluate()) {
      final tile = element.widget as ListTile;
      final key = (tile.key! as ValueKey<String>).value;
      final match = _resultKey.firstMatch(key);
      if (match == null) {
        continue;
      }
      final id = int.parse(match.group(1)!);
      if (seen.containsKey(id)) {
        continue;
      }
      final box = element.renderObject! as RenderBox;
      final dy = box.localToGlobal(Offset.zero).dy + position.pixels;
      final images = find
          .descendant(of: find.byKey(tile.key!), matching: find.byType(Image))
          .evaluate()
          .map((e) => (e.widget as Image).image)
          .toList();
      seen[id] = (
        dy: dy,
        row: (
          id: id,
          title: (tile.title! as Text).data!,
          art: images.isEmpty ? null : images.single,
        ),
      );
    }
    if (atLeast != null && seen.length >= atLeast) {
      break;
    }
    if (position.pixels >= position.maxScrollExtent) {
      // At the end: a page may be loading, and may lengthen the list.
      final before = position.maxScrollExtent;
      await mcSettle(tester);
      if (resultsPosition(tester).maxScrollExtent <= before &&
          !morePagesLoading()) {
        break;
      }
      continue;
    }
    position.jumpTo(
      (position.pixels + 300).clamp(0, position.maxScrollExtent),
    );
    await tester.pump();
  }
  resultsPosition(tester).jumpTo(0);
  // A page the scrolling asked for lands before the step ends.
  await mcSettle(tester);
  final rows = seen.values.toList()..sort((a, b) => a.dy.compareTo(b.dy));
  return [for (final r in rows) r.row];
}

/// Taps the result row titled [title] [times] times, [between] of fake time
/// apart (zero: within one frame), then settles.
Future<void> tapResult(
  WidgetTester tester,
  String title, {
  int times = 1,
  Duration between = Duration.zero,
}) async {
  final row = find.descendant(
    of: find.byKey(searchResultsKey),
    matching: find.text(title),
  );
  await tester.scrollUntilVisible(row, 200, scrollable: resultsScrollable());
  await mcSettle(tester);
  expect(row.hitTestable(), findsOneWidget, reason: 'one "$title" row');
  for (var i = 0; i < times; i++) {
    if (i > 0 && between > Duration.zero) {
      await tester.pump(between);
    }
    await tester.tap(row.hitTestable());
  }
  await mcSettle(tester);
}

/// Taps the chip labelled [label] in the group [group], scrolling its row
/// until the chip is on screen.
Future<void> tapChip(WidgetTester tester, Key group, String label) async {
  final chip = find.descendant(
    of: find.byKey(group),
    matching: find.byWidgetPredicate((w) => w is McChip && w.label == label),
  );
  expect(chip, findsOneWidget, reason: 'one "$label" chip');
  await tester.ensureVisible(chip);
  await tester.pump();
  await tester.tap(chip.hitTestable());
  await mcSettle(tester);
}

/// The labels of the chips of [group] that are selected.
List<String> selectedChips(WidgetTester tester, Key group) => [
  for (final chip in tester.widgetList<McChip>(
    find.descendant(of: find.byKey(group), matching: find.byType(McChip)),
  ))
    if (chip.selected) chip.label,
];

/// The recent searches on screen, top to bottom.
List<String> shownHistory(WidgetTester tester) {
  expect(
    find.byKey(searchHistoryKey),
    findsOneWidget,
    reason: 'the recent searches show',
  );
  return [
    for (final tile in tester.widgetList<ListTile>(
      find.descendant(
        of: find.byKey(searchHistoryKey),
        matching: find.byType(ListTile),
      ),
    ))
      (tile.title! as Text).data!,
  ];
}

/// Splits a step's comma-separated list (`'spi, amber'`).
List<String> listArgument(String text) => [
  for (final part in text.split(','))
    if (part.trim().isNotEmpty) part.trim(),
];

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  comicsFixtureSets.forEach(McFixtureSets.register);
}
