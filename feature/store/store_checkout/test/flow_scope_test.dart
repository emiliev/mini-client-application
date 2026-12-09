// The flow as a unit of wiring, entered through the barrel only. R17: its
// root imports (lib/src/di/flow_scope.dart) are complete, and a missing one
// fails at flow creation, naming the type (`mcgen wire` will generate the
// list, Phase D). The bloc is the flow's own: one per flow, shared by the
// step pages, closed with the flow.
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';

import 'feature/util/store_checkout_env.dart';

void main() {
  setUpAll(bddSetUpAll);

  Future<void> signIn(WidgetTester tester) async {
    final session = McTestSession.current;
    session.backend.useFixtureSet('identity.default');
    session.backend.useFixtureSet('commerce.purchases');
    await McTestContainer.initialize(session);
    await iAmSignedInAs(tester, 'reader@mini-client.test');
  }

  mcTestWidgets(
    "F081 the flow's container resolves every registration",
    (tester) async {
      await signIn(tester);
      await initFlow(tester, flowUnderTest);
      await mcSettle(tester);

      final page = tester.element(find.byKey(stepBodyKey(0)));
      // Navigator, repository, bloc (no factory parameters).
      await page.debugResolveAll();
      await mcSettle(tester);
    },
  );

  mcTestWidgets(
    'F081 a root without a forwarded type fails naming it',
    (tester) async {
      final session = McTestSession.current;
      // A root with Dio and Monitoring, but no session, which the flow
      // forwards.
      await initializeDIContainer([
        McDIInitializer((getIt, _) {
          getIt
            ..registerSingleton<Dio>(session.backend.backend.createDio())
            ..registerSingleton<Monitoring>(session.monitoring);
        }),
      ]);
      await tester.pumpWidget(
        McTestApp(session: session, home: flowUnderTest()),
      );
      await tester.pump();

      final error = tester.takeException();
      expect(error, isA<StateError>());
      expect('$error', contains('RootImport<SessionReader>'));
      expect(find.byKey(stepBodyKey(0)), findsNothing);
    },
  );

  mcTestWidgets(
    'F081 every step page uses McAppBar with McFlowBackButton as leading',
    (tester) async {
      await signIn(tester);
      await initFlow(tester, flowUnderTest);
      await mcSettle(tester);
      const fills = <List<(String, String)>>[
        [('Order reference', 'x')],
        [('Note for the store', 'x')],
      ];
      for (var step = 0; step < stepCount; step++) {
        final bar = tester.widget<McAppBar>(find.byType(McAppBar));
        expect(bar.leading, isA<McFlowBackButton>(), reason: 'step $step');
        if (step < stepCount - 1) {
          for (final (label, text) in fills[step]) {
            await enterText(tester, label, text);
          }
          await tester.tap(find.text('Next'));
          await mcSettle(tester);
        }
      }
      expect(flowState(tester, flowAnchor()).step, stepCount - 1);
    },
  );
}
