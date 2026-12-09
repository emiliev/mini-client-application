// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

// The flow as a unit of wiring, entered through the barrel only. R17: the
// root imports (lib/src/di/flow_scope.dart) are complete, and a missing one
// fails at flow creation, naming the type.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import 'feature/util/characters_appearances_env.dart';

void main() {
  setUpAll(bddSetUpAll);

  mcTestWidgets(
    "the flow's container resolves every registration",
    (tester) async {
      McTestSession.current.backend.useFixtureSet('characters.appearances');
      await initFlow(
        tester,
        () => appearancesTestHost(charactersAppearancesFlowUnderTest()),
      );
      await mcSettle(tester);

      final page = tester.element(find.byKey(appearancesGridKey));
      // Navigator, API, repository and the list bloc; the preview bloc takes
      // a factory parameter and is skipped by design (F-0018 fact 5).
      await page.debugResolveAll();
      await mcSettle(tester);
    },
  );

  mcTestWidgets(
    'a root without a forwarded type fails naming it',
    (tester) async {
      final session = McTestSession.current;
      // A root with Dio but no Monitoring, which the flow forwards.
      await initializeDIContainer([
        McDIInitializer(
          (getIt, _) => getIt.registerSingleton<Dio>(
            session.backend.backend.createDio(),
          ),
        ),
      ]);
      await tester.pumpWidget(
        McTestApp(
          session: session,
          home: appearancesTestHost(charactersAppearancesFlowUnderTest()),
        ),
      );
      await tester.pump();

      final error = tester.takeException();
      expect(error, isA<StateError>());
      expect('$error', contains('RootImport<Monitoring>'));
      expect(find.byKey(appearancesGridKey), findsNothing);
    },
  );

  mcTestWidgets(
    'the list page uses McAppBar with McFlowBackButton as leading',
    (tester) async {
      McTestSession.current.backend.useFixtureSet('characters.appearances');
      await initFlow(
        tester,
        () => appearancesTestHost(charactersAppearancesFlowUnderTest()),
      );
      await mcSettle(tester);

      final bar = tester.widget<McAppBar>(find.byType(McAppBar));
      expect(bar.leading, isA<McFlowBackButton>());
      // The DS bar draws the flow's widget inside its own AppBar.
      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.byType(McFlowBackButton),
        ),
        findsOneWidget,
      );
      expect(find.text('Appearances'), findsOneWidget);
    },
  );
}
