import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_event_bus/mc_event_bus.dart';
import 'package:mc_fixtures_editorial/mc_fixtures_editorial.dart';
import 'package:mc_fixtures_identity/mc_fixtures_identity.dart';
import 'package:mc_fixtures_media/mc_fixtures_media.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fixture_assets.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';
import 'package:news_article/news_article.dart';

class MockNewsArticleNavigator extends Mock implements NewsArticleNavigator {}

final Expando<MockNewsArticleNavigator> _navigators = Expando(
  'news_article navigator',
);
final Expando<List<Completer<bool>>> _signIns = Expando(
  'news_article sign-ins',
);
final Expando<List<DataChanged>> _changes = Expando('news_article changes');

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub;
/// `requestSignIn` answers with a pending future that a later step settles
/// (`signing in succeeds as` / `signing in is cancelled`), so a scenario can
/// look at the page while the feature waits for the app.
MockNewsArticleNavigator articlesNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

MockNewsArticleNavigator _newNavigator() {
  final navigator = MockNewsArticleNavigator();
  when(navigator.requestSignIn).thenAnswer((_) {
    final answer = Completer<bool>();
    pendingSignIns().add(answer);
    return answer.future;
  });
  return navigator;
}

/// The sign-ins the feature asked for and nobody answered yet, oldest first.
List<Completer<bool>> pendingSignIns() =>
    _signIns[McTestSession.current] ??= [];

/// Every `DataChanged` published on the bus since the article opened.
List<DataChanged> announcedChanges() => _changes[McTestSession.current] ??= [];

final Expando<bool> _observed = Expando('news_article observers');

/// The test root, once per test: the production-shaped container (unless an
/// earlier step such as `I am signed in as` made it), plus a listener on the
/// bus. Called by `I open article`.
Future<void> ensureArticlesContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
  if (_observed[session] ?? false) {
    return;
  }
  _observed[session] = true;
  final changes = announcedChanges();
  final subscription = diContainer<EventBus>().on<DataChanged>().listen(
    changes.add,
  );
  addTearDown(subscription.cancel);
}

/// The feature's string keys (plan 05 §3.5: steps find by key, never by type
/// of a feature widget).
const articleDetailsBodyKey = ValueKey<String>('news_article.body');
const articleFactsKey = ValueKey<String>('news_article.facts');
const favouriteErrorKey = ValueKey<String>('news_article.favourite.error');

/// The key of page [n] in `I open article {id} on two pages` (a test host
/// key, not a feature key).
ValueKey<String> articlePageKey(int n) =>
    ValueKey<String>('test.article.page.$n');

/// The details page's own scrollable.
Finder articleBodyScrollable() => find.descendant(
  of: find.byKey(articleDetailsBodyKey),
  matching: find.byType(Scrollable),
);

/// Drags the details page until [finder] is on screen.
Future<void> scrollArticleUntilVisible(
  WidgetTester tester,
  Finder finder,
) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: articleBodyScrollable().first,
  );
  await mcSettle(tester);
}

/// Scrolls [target] into view, then taps it [times] times, [between] of fake
/// time apart (zero: within one frame), then settles.
Future<void> tapArticleTarget(
  WidgetTester tester,
  Finder target, {
  int times = 1,
  Duration between = Duration.zero,
}) async {
  await scrollArticleUntilVisible(tester, target);
  expect(target.hitTestable(), findsOneWidget, reason: 'one tappable target');
  for (var i = 0; i < times; i++) {
    if (i > 0 && between > Duration.zero) {
      await tester.pump(between);
    }
    await tester.tap(target.hitTestable());
  }
  await mcSettle(tester);
}

/// The fixture user with [email].
FixtureUser fixtureUser(String email) =>
    fixtureUsers.firstWhere((u) => u.email == email);

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget articlesTestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget newsArticleFlowUnderTest(int id) =>
    NewsArticleFlow(navigator: articlesNavigator(), articleId: ArticleId(id));

/// Text with its non-breaking and narrow spaces as plain ones: intl puts
/// them between a German amount and its currency sign.
String plainSpaces(String text) => text.replaceAll(RegExp('[  ]'), ' ');

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  editorialFixtureSets.forEach(McFixtureSets.register);
  identityFixtureSets.forEach(McFixtureSets.register);
}
