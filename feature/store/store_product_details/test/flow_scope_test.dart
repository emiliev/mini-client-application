// The flow as a unit of wiring, entered through the barrel only. R17: its
// hand-written root imports (lib/src/di/flow_scope.dart) are complete, and a
// missing one fails at flow creation, naming the type (`mcgen wire` will
// generate the list, Phase D).
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_event_bus/mc_event_bus.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import 'feature/util/store_product_details_env.dart';

void main() {
  setUpAll(bddSetUpAll);

  void serve() {
    McTestSession.current.backend..useFixtureSet('commerce.products');
  }

  mcTestWidgets("the flow's container resolves every registration", (
    tester,
  ) async {
    serve();
    await initFlow(
      tester,
      () => productsTestHost(storeProductDetailsFlowUnderTest(540018)),
    );
    await mcSettle(tester);

    final page = tester.element(find.byKey(productDetailsBodyKey));
    // Navigator, API, repository and both blocs (no factory parameters).
    await page.debugResolveAll();
    await mcSettle(tester);
  });

  mcTestWidgets('a root without a forwarded type fails naming it', (
    tester,
  ) async {
    final session = McTestSession.current;
    // A root with Dio, the bus and Monitoring, but no session, which the
    // flow forwards.
    await initializeDIContainer([
      McDIInitializer((getIt, _) {
        getIt
          ..registerSingleton<Dio>(session.backend.backend.createDio())
          ..registerSingleton<EventBus>(EventBus())
          ..registerSingleton<Monitoring>(session.monitoring);
      }),
    ]);
    await tester.pumpWidget(
      McTestApp(
        session: session,
        home: productsTestHost(storeProductDetailsFlowUnderTest(540018)),
      ),
    );
    await tester.pump();

    final error = tester.takeException();
    expect(error, isA<StateError>());
    expect('$error', contains('RootImport<SessionReader>'));
    expect(find.byKey(productDetailsBodyKey), findsNothing);
  });

  mcTestWidgets('the details page uses McAppBar with McFlowBackButton', (
    tester,
  ) async {
    serve();
    await initFlow(
      tester,
      () => productsTestHost(storeProductDetailsFlowUnderTest(540018)),
    );
    await mcSettle(tester);

    final bar = tester.widget<McAppBar>(find.byType(McAppBar));
    expect(bar.leading, isA<McFlowBackButton>());
  });
}
