// T-0096: a widget test waits for the app's storage I/O by asking the
// FileStore, not by the clock, and never ends with a write in flight.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_storage/mc_storage.dart';
import 'package:mc_test_utils/session.dart';

/// A directory whose `create`, the first I/O call of every [FileStore.write],
/// waits [delay] of real time: one I/O call slower than any fixed real-time
/// budget, as on a loaded machine, made deterministic. The directory does
/// not change while it waits.
final class _SlowDirectory implements Directory {
  _SlowDirectory(this._real, this.delay);

  final Directory _real;
  final Duration delay;

  @override
  String get path => _real.path;

  @override
  Future<Directory> create({bool recursive = false}) async {
    // A root-zone timer runs on real time, also under the test's fake time.
    await Zone.root.run(() => Future<void>.delayed(delay));
    return _real.create(recursive: recursive);
  }

  @override
  void createSync({bool recursive = false}) =>
      _real.createSync(recursive: recursive);

  @override
  bool existsSync() => _real.existsSync();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<FileStore> _registerStore(FileStore store) async {
  await initializeDIContainer([
    McDIInitializer((getIt, _) => getIt.registerSingleton<FileStore>(store)),
  ]);
  return store;
}

void main() {
  late FileStore store;

  mcTestWidgets('T-0096-AC3 mcTestWidgets lets a write still running when the '
      'body ends land before it deletes the storage directory', (tester) async {
    final directory = McTestSession.current.storageDirectory;
    store = await _registerStore(FileStore(directory));
    unawaited(store.write('k', 'v'));
    expect(store.pendingOperations, 1);
    addTearDown(() {
      // Runs after the session's own clean-up, outside fake time: a write
      // left in flight there would never finish (its next step needs a pump).
      expect(store.pendingOperations, 0, reason: 'the write landed');
      expect(directory.existsSync(), isFalse, reason: 'and was deleted');
    });
  });

  group('T-0096-AC3 mcAppTestWidgets', () {
    late Directory storage;

    setUp(() async {
      await resetDIContainer();
      storage = Directory.systemTemp.createTempSync('storage_idle_test');
    });

    tearDown(() async {
      // What the app tests' tearDown does: no I/O may still be running.
      expect(store.pendingOperations, 0, reason: 'the write landed');
      await resetDIContainer();
      storage.deleteSync(recursive: true);
    });

    mcAppTestWidgets('T-0096-AC3 mcAppTestWidgets lets a write still running '
        'when the body ends land before the tearDown deletes the directory', (
      tester,
    ) async {
      store = await _registerStore(FileStore(storage));
      await tester.pumpWidget(const SizedBox.shrink());
      unawaited(store.write('k', 'v'));
      expect(store.pendingOperations, 1);
    });
  });

  mcTestWidgets('T-0096-AC3 mcAwaitStorageIdle waits for a write slower than '
      'any fixed budget, and the code that awaited it has run', (tester) async {
    store = await _registerStore(
      FileStore(
        _SlowDirectory(
          McTestSession.current.storageDirectory,
          const Duration(milliseconds: 600),
        ),
      ),
    );
    var saved = false;
    unawaited(store.write('k', 'v').then((_) => saved = true));

    await mcAwaitStorageIdle(tester);

    expect(saved, isTrue);
    expect(store.pendingOperations, 0);
    expect(store.readSync('k').getOrNull(), 'v');
  });

  mcTestWidgets('T-0096-AC3 mcAwaitStorageIdle waits for a write queued '
      'behind a future of the real zone, which starts only at a runAsync '
      'turn', (tester) async {
    store = await _registerStore(
      FileStore(McTestSession.current.storageDirectory),
    );
    // A queue first used inside runAsync, as Session's is after
    // `I am signed in as`: its tail is a future of the real zone.
    late Future<void> tail;
    await tester.runAsync(() async {
      tail = Future<void>.value();
      await tail;
    });
    var saved = false;
    unawaited(
      tail.then((_) => store.write('k', 'v')).then((_) => saved = true),
    );
    expect(store.pendingOperations, 0, reason: 'the write has not started');

    await mcAwaitStorageIdle(tester);

    expect(saved, isTrue);
    expect(store.readSync('k').getOrNull(), 'v');
  });

  mcTestWidgets('T-0096-AC3 failure 3: the old 20-round budget gives up '
      'before a sign-in whose save lands after round 20, so awaiting its '
      'answer would hang; mcSettleWithStorageIo waits for it', (tester) async {
    store = await _registerStore(
      FileStore(
        _SlowDirectory(
          McTestSession.current.storageDirectory,
          const Duration(seconds: 5),
        ),
      ),
    );
    // The stand-in sign-in of the wiring tests: Sign in answers once the
    // session is saved.
    bool? answer;
    Future<void> signIn() async {
      await store.write('session', {'userId': 'u-1'});
      answer = true;
    }

    await tester.pumpWidget(
      MaterialApp(
        home: TextButton(onPressed: signIn, child: const Text('Sign in')),
      ),
    );
    await tester.tap(find.text('Sign in'));

    // `_settleRealIo` of the wiring routes tests before T-0096.
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pumpAndSettle();
    }
    expect(
      answer,
      isNull,
      reason:
          'the budget ran out first: `await pending` here never returns, '
          'as nothing pumps the fake zone again (the 50 s hang of F-0097)',
    );

    await mcSettleWithStorageIo(tester);
    expect(answer, isTrue);
  });

  mcTestWidgets('T-0096-AC3 mcSettleWithStorageIo waits for a write a frame '
      'queues behind a future of the real zone', (tester) async {
    store = await _registerStore(
      FileStore(McTestSession.current.storageDirectory),
    );
    late Future<void> tail;
    await tester.runAsync(() async {
      tail = Future<void>.value();
      await tail;
    });
    var saved = false;
    // Fires inside the settle's first frame; its write starts only at the
    // next runAsync turn.
    Timer(const Duration(milliseconds: 50), () {
      unawaited(
        tail.then((_) => store.write('k', 'v')).then((_) => saved = true),
      );
    });

    await mcSettleWithStorageIo(tester);

    expect(saved, isTrue);
  });

  test('T-0096-AC3 mcRunThenCleanUp: a clean-up failure does not replace the '
      "body's failure", () async {
    var cleaned = false;
    await expectLater(
      mcRunThenCleanUp(
        () async => throw StateError('the body'),
        () async {
          cleaned = true;
          throw StateError('the clean-up');
        },
      ),
      throwsA(
        isA<StateError>().having((e) => e.message, 'message', 'the body'),
      ),
    );
    expect(cleaned, isTrue);
  });

  test('T-0096-AC3 mcRunThenCleanUp: a clean-up failure after a passing body '
      'is thrown', () async {
    await expectLater(
      mcRunThenCleanUp(
        () async {},
        () async => throw StateError('the clean-up'),
      ),
      throwsA(
        isA<StateError>().having((e) => e.message, 'message', 'the clean-up'),
      ),
    );
  });

  mcTestWidgets('T-0096-AC3 an unmount that throws still lets the storage I/O '
      'land before the directory goes', (tester) async {
    store = await _registerStore(
      FileStore(McTestSession.current.storageDirectory),
    );
    Object? thrown;
    try {
      await mcUnmountAndAwaitStorage(
        tester,
        // A dispose that starts a write, then throws.
        unmount: () async {
          unawaited(store.write('k', 'v'));
          throw StateError('the unmount');
        },
      );
    } on StateError catch (e) {
      thrown = e;
    }
    expect(thrown, isA<StateError>(), reason: 'the unmount error is kept');
    expect(store.pendingOperations, 0, reason: 'the write landed');
  });

  mcTestWidgets('T-0096-AC3 mcSettleWithStorageIo settles a screen whose '
      'spinner runs until a slow write lands', (tester) async {
    store = await _registerStore(
      FileStore(
        _SlowDirectory(
          McTestSession.current.storageDirectory,
          const Duration(milliseconds: 600),
        ),
      ),
    );
    final saving = store.write('k', 'v');
    await tester.pumpWidget(
      MaterialApp(
        home: FutureBuilder<Object?>(
          future: saving,
          builder: (context, snapshot) => snapshot.hasData
              ? const Text('saved')
              : const CircularProgressIndicator(),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await mcSettleWithStorageIo(tester);

    expect(find.text('saved'), findsOneWidget);
    expect(store.pendingOperations, 0);
  });

  mcTestWidgets(
    'T-0096-AC3 mcAwaitStorageIdle with nothing pending stops after '
    'two quiet rounds',
    (tester) async {
      expect(FileStore.pendingOperationsInIsolate, 0);
      var pumps = 0;
      await mcAwaitStorageIdle(tester, afterEachPump: () => pumps++);
      expect(pumps, 3, reason: 'the first pump, then two quiet rounds');
    },
  );

  group('T-0096-AC3 a call an earlier test left running', () {
    late Directory leakDirectory;

    setUpAll(
      () => leakDirectory = Directory.systemTemp.createTempSync('mc_leak_'),
    );

    tearDownAll(() async {
      // The leaked write's last I/O call ended long ago; only its next step
      // (in the finished test's zone) never runs.
      await Future<void>.delayed(const Duration(milliseconds: 200));
      leakDirectory.deleteSync(recursive: true);
    });

    // Not a wrapper, on purpose: it ends with a write running, which then
    // never ends.
    testWidgets('T-0096-AC3 (a plain testWidgets that leaves a write '
        'running)', (tester) async {
      unawaited(FileStore(leakDirectory).write('k', 'v'));
      expect(FileStore.pendingOperationsInIsolate, greaterThan(0));
    });

    mcTestWidgets('T-0096-AC3 it does not hold up the next test: its storage '
        'wait returns at once', (tester) async {
      expect(FileStore.pendingOperationsInIsolate, greaterThan(0));
      final waited = Stopwatch()..start();
      await mcAwaitStorageIdle(tester);
      expect(waited.elapsed, lessThan(const Duration(seconds: 5)));
    });

    mcTestWidgets('T-0096-AC3 a storage wait that times out names the test '
        'that left it running', (tester) async {
      store = await _registerStore(
        FileStore(
          _SlowDirectory(
            McTestSession.current.storageDirectory,
            const Duration(seconds: 2),
          ),
        ),
      );
      unawaited(store.write('k', 'v'));
      TestFailure? failure;
      try {
        await mcAwaitStorageIdle(
          tester,
          limit: const Duration(milliseconds: 200),
        );
      } on TestFailure catch (f) {
        failure = f;
      }
      expect(
        failure?.message,
        allOf(
          contains('1 FileStore calls of this test pending'),
          contains('left running by earlier tests'),
          contains(
            'a test after "T-0096-AC3 mcAwaitStorageIdle with nothing '
            'pending',
          ),
        ),
      );
    });
  });
}
