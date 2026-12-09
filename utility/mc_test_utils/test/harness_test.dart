import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/mocks.dart';
import 'package:mc_test_utils/session.dart';
import 'package:mc_test_utils/test_container.dart';

import 'support.dart';

/// Dio needs the real event loop, which fake async only gives inside runAsync.
Future<Response<Object?>> _get(WidgetTester tester, Dio dio, String path) =>
    tester
        .runAsync(
          () => dio.get<Object?>(
            path,
            options: Options(validateStatus: (_) => true),
          ),
        )
        // runAsync yields null only if its callback does.
        .then((r) => r!);

void main() {
  setUpAll(registerThingsSet);

  mcTestWidgets('T-0026-AC1 an endpoint with no fixture set fails by route', (
    tester,
  ) async {
    final session = McTestSession.current;
    await initFlow(tester, thingsFlow);
    await mcSettle(tester);

    // The app saw a 404 and showed its error state...
    expect(find.text('error'), findsOneWidget);
    // ...and the harness names the route.
    expect(session.backend.unmatched, ['GET /v1/things']);
    expect(
      session.backend.verify,
      throwsA(
        isA<TestFailure>().having(
          (f) => f.message,
          'message',
          allOf(
            contains('Unmatched request GET /v1/things'),
            contains('active: none'),
          ),
        ),
      ),
    );
    // The wrapper reports it too, also when the body threw first.
    await expectLater(
      session.guard(() async => throw StateError('boom')),
      throwsA(
        isA<TestFailure>().having(
          (f) => f.message,
          'message',
          allOf(
            contains('Unmatched request GET /v1/things'),
            contains('The test body failed: Bad state: boom'),
          ),
        ),
      ),
    );
    await expectLater(session.guard(() async {}), throwsA(isA<TestFailure>()));
    // Provoked on purpose: acknowledge it so this test can pass.
    expect(session.backend.takeUnmatched(), ['GET /v1/things']);
    await session.guard(() async {});
    await expectLater(
      session.guard(() async => throw StateError('plain')),
      throwsA(isA<StateError>()),
    );
  });

  mcTestWidgets('fixture set answers; recorded requests and routes', (
    tester,
  ) async {
    final backend = McTestSession.current.backend..useFixtureSet(thingsSet);
    backend.useFixtureSet(thingsSet); // idempotent
    expect(backend.activeFixtureSets, {thingsSet});
    await initFlow(tester, thingsFlow);
    await mcSettle(tester);

    expect(find.text('alpha,beta'), findsOneWidget);
    final request = backend.requests.single;
    expect(request.routeKey, 'GET /v1/things');
    expect(request.toString(), 'GET /v1/things');
    expect(matchesRequest(request, 'GET /v1/things'), isTrue);
    expect(matchesRequest(request, 'get /v1/things?offset=2'), isFalse);
    expect(matchesRequest(request, 'POST /v1/things'), isFalse);
    expect(matchesRequest(request, '* /v1/things'), isTrue);
    expect(
      RecordedRequest(
        method: 'GET',
        path: '/v1/x',
        query: const {'a': '1'},
      ).toString(),
      'GET /v1/x?a=1',
    );
    expect(backend.unmatched, isEmpty);
  });

  mcTestWidgets('route syntax and unknown names are rejected', (tester) async {
    final backend = McTestSession.current.backend;
    expect(() => backend.useFixtureSet('nope'), throwsArgumentError);
    expect(
      () => backend.fail('/v1/things', BackendFailure.timeout),
      throwsA(isA<ArgumentError>()),
    );
    expect(() => backend.release('GET /v1/things'), throwsStateError);
    expect(McFixtureSets.names, contains(thingsSet));
    for (final failure in BackendFailure.values) {
      expect(failure.kind, isA<FailureKind>());
    }
  });

  mcTestWidgets('T-0026-AC3 fail(times: 1) fails once, the retry succeeds', (
    tester,
  ) async {
    final backend = McTestSession.current.backend
      ..useFixtureSet(thingsSet)
      ..fail('GET /v1/things', BackendFailure.serverError, times: 1);
    await initFlow(tester, thingsFlow);
    await mcSettle(tester);

    expect(find.text('alpha,beta'), findsOneWidget);
    expect(backend.requests.map((r) => r.routeKey), [
      'GET /v1/things',
      'GET /v1/things',
    ]);
    expect(backend.backend.recentTraffic.map((t) => t.status), [500, 200]);
  });

  mcTestWidgets(
    'T-0032-AC2 recover() ends injected failures on the engine and in the '
    'harness, so an unrouted request is reported again',
    (tester) async {
      final backend = McTestSession.current.backend
        ..useFixtureSet(thingsSet)
        ..fail('GET /v1/things', BackendFailure.serverError)
        ..fail('GET /v1/nowhere', BackendFailure.offline);
      final dio = backend.backend.createDio()
        ..httpClientAdapter = backend.adapter;

      expect((await _get(tester, dio, '/v1/things')).statusCode, 500);
      final offline = await tester.runAsync(() async {
        try {
          await dio.get<Object?>('/v1/nowhere');
          return null;
        } on DioException catch (e) {
          return e.type;
        }
      });
      expect(offline, DioExceptionType.connectionError);
      // A failed unrouted path is the rule's doing, not unmatched.
      expect(backend.unmatched, isEmpty);

      backend.recover();

      expect((await _get(tester, dio, '/v1/things')).statusCode, 200);
      expect((await _get(tester, dio, '/v1/nowhere')).statusCode, 404);
      expect(backend.takeUnmatched(), ['GET /v1/nowhere']);
    },
  );

  mcTestWidgets(
    'T-0032-AC2 recover() ends the scenario and keeps the store, the traffic '
    'and the recorded requests',
    (tester) async {
      final backend = McTestSession.current.backend
        ..useFixtureSet(thingsSet)
        ..useDomain(_NotesDomain());
      final dio = backend.backend.createDio()
        ..httpClientAdapter = backend.adapter;
      await tester.runAsync(() => dio.post<Object?>('/v1/notes'));
      await tester.runAsync(() => dio.post<Object?>('/v1/notes'));
      backend.backend.useScenario('things_down');
      expect((await _get(tester, dio, '/v1/things')).statusCode, 503);

      backend.recover();

      expect((await _get(tester, dio, '/v1/things')).statusCode, 200);
      final notes = await _get(tester, dio, '/v1/notes');
      expect(notes.data, {'notes': 2}, reason: 'the store survives');
      expect(backend.requests, hasLength(5));
      expect(backend.backend.recentTraffic, hasLength(5));
    },
  );

  mcTestWidgets('fail() with a query subset only fails matching requests', (
    tester,
  ) async {
    final backend = McTestSession.current.backend
      ..useFixtureSet(thingsSet)
      ..fail('GET /v1/things?page=2', BackendFailure.offline);
    await initFlow(tester, thingsFlow);
    await mcSettle(tester);
    expect(find.text('alpha,beta'), findsOneWidget);
    expect(backend.backend.recentTraffic.single.status, 200);
  });

  mcTestWidgets('T-0026-AC3 hold keeps loading observable until release', (
    tester,
  ) async {
    final backend = McTestSession.current.backend
      ..useFixtureSet(thingsSet)
      ..hold('GET /v1/things');
    await initFlow(tester, thingsFlow);
    await mcSettle(tester);

    expect(find.text('loading'), findsOneWidget);
    expect(backend.hasHolds, isTrue);
    expect(backend.requests, hasLength(1));

    await backend.release('GET /v1/things');
    await mcSettle(tester);
    expect(backend.hasHolds, isFalse);
    expect(find.text('alpha,beta'), findsOneWidget);
    expect(find.text('loading'), findsNothing);
  });

  mcTestWidgets('T-0056-AC6 holdNext holds only the next request: a later '
      'one is answered at once, and the held one after release', (
    tester,
  ) async {
    final backend = McTestSession.current.backend
      ..useFixtureSet(thingsSet)
      ..holdNext('GET /v1/things');
    await McTestContainer.initialize(McTestSession.current);
    final dio = McTestContainer.dio;
    final order = <String>[];
    final first = dio
        .get<Object?>('/v1/things')
        .then((_) => order.add('first'));
    await tester.pump(const Duration(milliseconds: 10));
    final second = dio
        .get<Object?>('/v1/things')
        .then((_) => order.add('second'));
    await tester.pump(const Duration(milliseconds: 10));

    expect(backend.requests, hasLength(2));
    expect(order, ['second'], reason: 'the newer request was not held');
    expect(backend.hasHolds, isTrue);

    await backend.release('GET /v1/things');
    await tester.pump(const Duration(milliseconds: 10));
    await Future.wait([first, second]);
    expect(order, ['second', 'first']);
    expect(backend.hasHolds, isFalse);

    // A plain hold keeps holding every matching request.
    backend.hold('GET /v1/things');
    final third = dio.get<Object?>('/v1/things').then((_) => order.add('3'));
    final fourth = dio.get<Object?>('/v1/things').then((_) => order.add('4'));
    await tester.pump(const Duration(milliseconds: 10));
    expect(order, ['second', 'first']);
    await backend.release('GET /v1/things');
    await tester.pump(const Duration(milliseconds: 10));
    await Future.wait([third, fourth]);
    expect(order, ['second', 'first', '3', '4']);
  });

  mcTestWidgets('T-0056-AC6 an unreleased holdNext fails the test too', (
    tester,
  ) async {
    final session = McTestSession.current;
    session.backend.holdNext('GET /v1/things');
    await expectLater(
      session.guard(() async {}),
      throwsA(
        isA<TestFailure>().having(
          (f) => f.message,
          'message',
          contains('Held request never released: GET /v1/things'),
        ),
      ),
    );
    session.backend.clearHolds();
  });

  mcTestWidgets('an unreleased hold fails the test', (tester) async {
    final session = McTestSession.current;
    session.backend.hold('GET /v1/things?x=1');
    await expectLater(
      session.guard(() async {}),
      throwsA(
        isA<TestFailure>().having(
          (f) => f.message,
          'message',
          contains('Held request never released: GET /v1/things'),
        ),
      ),
    );
    session.backend.clearHolds();
    await session.guard(() async {});
  });

  mcTestWidgets('T-0026-AC3 fixture-set scenarios are selectable', (
    tester,
  ) async {
    final backend = McTestSession.current.backend..useFixtureSet(thingsSet);
    expect(backend.backend.scenarioNames, contains('things_down'));
    backend.backend.useScenario('things_down');
    await initFlow(tester, thingsFlow);
    await mcSettle(tester);
    expect(find.text('error'), findsOneWidget);
    // Every attempt (the request and both retries) got the injected 503.
    expect(backend.backend.recentTraffic.map((t) => t.status), [503, 503, 503]);
    expect(backend.unmatched, isEmpty);
  });

  mcTestWidgets(
    'T-0026-AC1 malformed URLs reach the engine, which answers 400',
    (tester) async {
      final backend = McTestSession.current.backend..useFixtureSet(thingsSet);
      await McTestContainer.initialize(McTestSession.current);
      final dio = McTestContainer.dio;
      for (final path in ['/v1/things/%FF', '/v1/things?q=%FF']) {
        final response = await _get(tester, dio, path);
        expect(response.statusCode, 400, reason: path);
      }
      expect(backend.unmatched, isEmpty);
    },
  );

  mcTestWidgets(
    'T-0026-AC3 a failed unrouted path is answered, not unmatched',
    (tester) async {
      final backend = McTestSession.current.backend
        ..fail('GET /v1/ghost', BackendFailure.serverError, times: 1);
      await McTestContainer.initialize(McTestSession.current);
      final dio = McTestContainer.dio;
      final response = await _get(tester, dio, '/v1/ghost');
      expect(response.statusCode, 500);
      expect(backend.unmatched, isEmpty);
      // The rule is spent: the next request has no route and no failure.
      await _get(tester, dio, '/v1/ghost');
      expect(backend.unmatched, ['GET /v1/ghost']);
      backend.takeUnmatched();
    },
  );

  mcTestWidgets('T-0026-AC3 a held request honours cancellation', (
    tester,
  ) async {
    final backend = McTestSession.current.backend
      ..useFixtureSet(thingsSet)
      ..hold('GET /v1/things');
    await McTestContainer.initialize(McTestSession.current);
    final token = CancelToken();
    final pending = McTestContainer.dio.get<Object?>(
      '/v1/things',
      cancelToken: token,
    );
    final outcome = pending.then<Object?>(
      (_) => null,
      onError: (Object e) => e,
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(backend.requests, hasLength(1));
    token.cancel();
    await tester.pump(const Duration(milliseconds: 100));
    final error = await outcome;
    expect(error, isA<DioException>());
    expect((error! as DioException).type, DioExceptionType.cancel);
    backend.clearHolds();
  });

  mcTestWidgets('MockMonitoring records; createMockMonitoring is fresh', (
    tester,
  ) async {
    final monitoring = createMockMonitoring();
    await monitoring.log('hello', level: LogLevel.warning);
    await monitoring.trackEvent('opened', attributes: {'a': 1});
    await monitoring.recordError(StateError('x'), null);
    expect(monitoring.entries, hasLength(3));
    expect(monitoring.logs.single.message, 'hello');
    expect(monitoring.events.single.name, 'opened');
    expect(monitoring.errors.single.error, isA<StateError>());
    monitoring.clear();
    expect(monitoring.entries, isEmpty);
    expect(createMockMonitoring().entries, isEmpty);
  });

  test('T-0026-AC1 session is unavailable outside mcTestWidgets', () {
    expect(McTestSession.isActive, isFalse);
    expect(() => McTestSession.current, throwsStateError);
  });

  test('tags: T-/MC- tags go into the name, the rest stay Dart tags', () {
    final (name, dartTags) = McTestSession.splitTags('opens', [
      '@T-0123-AC1',
      'MC-chronicle-02',
      '@golden',
    ]);
    expect(name, 'opens [T-0123-AC1 MC-chronicle-02]');
    expect(dartTags, ['golden']);
    expect(McTestSession.splitTags('plain', null).$1, 'plain');
  });

  testWidgets('mcSettle outside a session just settles', (tester) async {
    await tester.pumpWidget(const SizedBox());
    await mcSettle(tester);
  });
}

/// `POST /v1/notes` counts in the engine's store; `GET /v1/notes` reads it.
class _NotesDomain implements MockDomain {
  @override
  String get name => 'notes';

  @override
  void register(MockRouter router, MockDomainEnvironment environment) {
    router
      ..post('/v1/notes', (request, context) {
        context.store['notes'] = ((context.store['notes'] as int?) ?? 0) + 1;
        return const MockResponse.ok({'ok': true});
      })
      ..get(
        '/v1/notes',
        (request, context) =>
            MockResponse.ok({'notes': context.store['notes'] ?? 0}),
      );
  }

  @override
  Map<String, MockScenario> get scenarios => const {};
}
