import 'package:community_review_compose/community_review_compose.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_feature_flow/testing.dart';
import 'package:mc_fixtures_community/mc_fixtures_community.dart';
import 'package:mc_fixtures_identity/mc_fixtures_identity.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';
import 'package:mocktail/mocktail.dart';

/// The app's side of the feature contract, doubled (plan 05 §3.5). The
/// navigator has no methods: the flow ends with its result.
class MockCommunityReviewComposeNavigator extends Mock
    implements CommunityReviewComposeNavigator {}

final Expando<List<ReviewId?>> _results = Expando(
  'community_review_compose results',
);

/// Every result the flow completed with (`onComplete`), in order: the flow
/// result as the wiring would receive it.
List<ReviewId?> flowResults() => _results[McTestSession.current] ??= [];

/// The flow as the app builds it, with a result recorder in place of the
/// route's pop.
Widget flowUnderTest() => CommunityReviewComposeFlow(
  navigator: MockCommunityReviewComposeNavigator(),
  onComplete: flowResults().add,
);

/// The number of steps the flow has.
const int stepCount = 3;

/// The key of the body of step [step] (0-based). It mirrors the feature's own
/// constant (plan 05 §3.5: steps find by key, never by the type of a feature
/// widget).
ValueKey<String> stepBodyKey(int step) =>
    ValueKey<String>('community_review_compose.step.$step');

/// The key of the review's saving indicator.
const savingKey = ValueKey<String>('community_review_compose.saving');

/// The text field labelled [label] (its `McTextField`'s `TextField`).
Finder textFieldLabelled(String label) => find.ancestor(
  of: find.text(label),
  matching: find.byType(TextField),
);

/// Replaces the text of the field labelled [label], as typing does, then
/// moves the focus away so the field reports it was touched.
Future<void> enterText(WidgetTester tester, String label, String text) async {
  final field = textFieldLabelled(label).hitTestable();
  expect(field, findsOneWidget, reason: 'one field labelled "$label"');
  await tester.enterText(field, text);
  await mcSettle(tester);
  FocusManager.instance.primaryFocus?.unfocus();
  await mcSettle(tester);
}

/// The field labelled [label] shows [text].
void expectFieldText(WidgetTester tester, String label, String text) {
  final field = textFieldLabelled(label);
  expect(field, findsOneWidget, reason: 'one field labelled "$label"');
  expect(tester.widget<TextField>(field).controller!.text, text);
}

/// [text] shows as the error of the field labelled [label].
void expectErrorUnder(WidgetTester tester, String label, String text) {
  final field = textFieldLabelled(label);
  expect(field, findsOneWidget, reason: 'one field labelled "$label"');
  final decoration = tester.widget<TextField>(field).decoration!;
  final error = decoration.error;
  expect(error, isNotNull, reason: '"$label" shows an error');
  expect(
    find.descendant(of: find.byWidget(error!), matching: find.text(text)),
    findsOneWidget,
    reason: 'the error under "$label"',
  );
}

/// The user signs out from another screen: the real `AuthApi.signOut`,
/// inside `runAsync` (the session clears a real file, F-0038).
Future<void> endSessionElsewhere(WidgetTester tester) async {
  await tester.runAsync(() => diContainer<AuthApi>().signOut());
  await mcSettle(tester);
}

/// What the flow state holds, as the tests see it.
typedef FlowStateView = ({int step});

/// The flow's current state, through `mc_feature_flow`'s public test hook.
/// The state type is package-private (R4), so the hook is asked for
/// `dynamic`. [anchor] is any widget of the flow.
FlowStateView flowState(WidgetTester tester, Finder anchor) {
  expect(anchor, findsWidgets, reason: 'the flow is open');
  final dynamic state = flowStateOf<dynamic>(tester.element(anchor.first));
  return (step: state.step as int);
}

/// Any widget of the flow, on screen or not (an anchor for [flowState]).
Finder flowAnchor() => find.byType(Scaffold, skipOffstage: false);

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  communityFixtureSets.forEach(McFixtureSets.register);
  identityFixtureSets.forEach(McFixtureSets.register);
}

/// The test root, once per test: the production-shaped container, unless an
/// earlier step such as `I am signed in as` made it.
Future<void> ensureContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
}
