import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_analytics/mc_analytics.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_storage/mc_storage.dart';
import 'package:mc_test_utils/backend_harness.dart';
import 'package:mc_test_utils/fonts.dart';
import 'package:mc_test_utils/mocks.dart';
import 'package:mc_test_utils/test_flags.dart';

/// The reference surface: iPhone 17 Pro, logical pixels at DPR 1.
const Size mcReferenceSurface = Size(402, 874);

/// Everything one test owns. A new one is made for every [mcTestWidgets] test
/// and nothing survives it, so tests never see each other's state.
final class McTestSession {
  McTestSession._()
    : backend = McBackendHarness(),
      monitoring = createMockMonitoring(),
      storageDirectory = Directory.systemTemp.createTempSync('mc_test_');

  static McTestSession? _current;

  /// The running test's session. Throws outside [mcTestWidgets].
  static McTestSession get current =>
      _current ??
      (throw StateError(
        'No test session: McTestSession is only available inside '
        'mcTestWidgets.',
      ));

  /// True while an [mcTestWidgets] test runs.
  static bool get isActive => _current != null;

  /// The doubled network.
  final McBackendHarness backend;

  final MockMonitoring monitoring;

  /// What analytics delivered, in order (consent is granted in the test
  /// container). The sink is the one `Analytics` was built over, so the BDD
  /// steps `the analytics event ... was tracked` read it.
  final InMemoryAnalyticsSink analytics = InMemoryAnalyticsSink();

  /// The feature flags' stub remote snapshot (P-107): the test container
  /// registers it as the root's `FeatureFlagsReader`, and the BDD step
  /// `the flag {key} is {value}` sets it.
  final McTestFlags flags = McTestFlags();

  /// A temporary directory standing in for the app's storage directory.
  final Directory storageDirectory;

  /// Used by `initFlow`; a test sets them before pumping.
  double textScale = 1.0;
  McThemeVariant themeVariant = McThemeVariant.light;
  Locale locale = const Locale('en');

  /// Set once `McTestContainer.initialize` has run.
  bool containerInitialized = false;

  Future<void> _setUp(WidgetTester tester) async {
    _current = this;
    await mcLoadFonts();
    await resetDIContainer();
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = mcReferenceSurface;
  }

  Future<void> _finish(WidgetTester tester) => mcRunThenCleanUp(
    // Unmount first, so flows dispose their child containers; then let the
    // storage I/O still running land (a session or cache write the screen
    // did not wait for), also when the unmount threw: deleting the directory
    // under it fails, or it recreates a file there (T-0096).
    () => mcUnmountAndAwaitStorage(tester),
    () async {
      debugDefaultTargetPlatformOverride = null;
      tester.view.reset();
      _current = null;
      await resetDIContainer();
      if (storageDirectory.existsSync()) {
        storageDirectory.deleteSync(recursive: true);
      }
    },
  );

  /// Runs [body], then fails on unmatched requests and unreleased holds. When
  /// [body] itself throws after an unmatched request, the failure names the
  /// route (the 404 the app saw is only a symptom).
  Future<void> guard(Future<void> Function() body) async {
    try {
      await body();
    } on Object catch (error, stack) {
      if (backend.unmatched.isNotEmpty) {
        try {
          backend.verify();
        } on TestFailure catch (failure) {
          Error.throwWithStackTrace(
            TestFailure('${failure.message}\nThe test body failed: $error'),
            stack,
          );
        }
      }
      rethrow;
    }
    backend.verify();
  }

  static final RegExp _traceTag = RegExp(r'^(T-\d+-AC\d+|MC-[\w-]+)$');

  /// Moves `T-XXXX-ACn` / `MC-...` tags into the test name (KD4); everything
  /// else stays a Dart tag.
  static (String name, List<String> dartTags) splitTags(
    String description,
    List<String>? tags,
  ) {
    final clean = [
      for (final t in tags ?? const <String>[]) t.replaceFirst('@', ''),
    ];
    final trace = clean.where(_traceTag.hasMatch).toList();
    final dart = clean.where((t) => !_traceTag.hasMatch(t)).toList();
    return (
      trace.isEmpty ? description : '$description [${trace.join(' ')}]',
      dart,
    );
  }
}

/// A widget test with a fresh world (Tide's `testWidgets`, hardened).
///
/// Per test it creates a [McTestSession] (strict zero-latency backend, mock
/// monitoring, storage directory), resets the DI container, sets the iOS
/// platform and a 402x874 @1x surface, and loads the bundled fonts. After the
/// body it fails on unmatched requests and unreleased holds, then restores
/// every global, also when the body throws.
void mcTestWidgets(
  String description,
  WidgetTesterCallback body, {
  List<String>? tags,
  Timeout? timeout,
}) {
  final (name, dartTags) = McTestSession.splitTags(description, tags);
  testWidgets(
    name,
    (tester) async {
      // Constructed first: nothing global is touched if it fails.
      final session = McTestSession._();
      _StorageLedger.startTest(name);
      try {
        await mcRunThenCleanUp(() async {
          await session._setUp(tester);
          await session.guard(() => body(tester));
        }, () => session._finish(tester));
      } finally {
        _StorageLedger.endTest(name);
      }
    },
    tags: dartTags.isEmpty ? null : dartTags,
    timeout: timeout,
  );
}

/// How an action step ends (never a bare `pumpAndSettle`): 500 ms fires
/// debounce timers (the repo-wide maximum), then the tree settles. While a
/// hold keeps an indicator spinning, two fixed frames are pumped instead.
Future<void> mcSettle(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  if (McTestSession.isActive && McTestSession.current.backend.hasHolds) {
    await tester.pump();
    await tester.pump();
    return;
  }
  await tester.pumpAndSettle();
}

/// Pumps until no [FileStore] has a read, write or delete left
/// ([FileStore.pendingOperationsInIsolate] is 0), so the app's real file I/O
/// has landed and the code that awaited it has run (T-0096).
///
/// A `testWidgets` body runs on fake time, and a real read or write only
/// completes once real time passes (F-0038 fact 1). Each `dart:io` call is
/// one hop: real time completes it, then a pump runs the code that awaited
/// it, which may start the next call. So this alternates a short `runAsync`
/// (real time) and a `pump` until no store is busy. It knows the I/O is
/// done; it does not guess from the clock or from the directory, so a slow
/// disk or a loaded machine only makes it take longer (F-0098). It counts
/// every store, also one a container has not published yet (boot reading
/// the saved session).
///
/// It stops after two rounds in a row (each a `runAsync` turn and a pump)
/// that end with nothing pending. A call can be queued behind a future of the
/// real zone (a session first used inside `runAsync`, as `I am signed in as`
/// does): its next step is a microtask of the real zone, which runs at the
/// next `runAsync` turn, and only then does the [FileStore] call start. One
/// turn always runs it, whatever the machine's speed (microtasks run before
/// any timer); the second quiet round covers a call queued behind such a
/// step (T-0096, F-0098).
///
/// Call it before deleting the storage directory and before reading what the
/// I/O changes. It does not advance fake time (no debounce fires) and does
/// not settle the screen. [afterEachPump] runs after every pump, so a caller
/// can check what the screen shows while the I/O lands (a state that must
/// never show). It fails if I/O is still pending after [limit] of real time:
/// a call that never completes, rather than a slow one.
Future<void> mcAwaitStorageIdle(
  WidgetTester tester, {
  void Function()? afterEachPump,
  Duration limit = const Duration(seconds: 20),
}) async {
  await tester.pump();
  afterEachPump?.call();
  final waited = Stopwatch()..start();
  var quietRounds = 0;
  while (quietRounds < 2) {
    if (waited.elapsed > limit) {
      fail(
        'storage I/O did not finish within $limit: '
        '${_StorageLedger.pendingOfThisTest} FileStore calls of this test '
        'pending${_StorageLedger.leakNote}',
      );
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1)),
    );
    await tester.pump();
    afterEachPump?.call();
    quietRounds = _StorageLedger.pendingOfThisTest == 0 ? quietRounds + 1 : 0;
  }
}

/// What earlier tests of this isolate left running (T-0096).
///
/// A call still running when its test is over never completes (its next
/// step belongs to that test's fake-async zone, which no one pumps again),
/// so [FileStore.pendingOperationsInIsolate] never returns to 0. Each test
/// therefore waits for the count it started with, not for 0, and the
/// earlier test that left calls running is named when this one times out.
abstract final class _StorageLedger {
  static int _baseline = 0;
  static int _atLastEnd = 0;
  static String? _lastTest;
  static String? _leakedBy;
  static int _leaked = 0;

  /// Called by [mcTestWidgets] and [mcAppTestWidgets] before the body.
  static void startTest(String description) {
    final now = FileStore.pendingOperationsInIsolate;
    if (now > _atLastEnd) {
      // Left by a test between the last wrapped one and this one.
      _leakedBy ??= _lastTest == null
          ? 'a test before "$description" that is not mcTestWidgets or '
                'mcAppTestWidgets'
          : 'a test after "$_lastTest" that is not mcTestWidgets or '
                'mcAppTestWidgets';
      _leaked += now - _atLastEnd;
    }
    _baseline = now;
    _lastTest = description;
  }

  /// Called after the clean-up of a wrapped test, also when it failed.
  static void endTest(String description) {
    final now = FileStore.pendingOperationsInIsolate;
    if (now > _baseline) {
      _leakedBy ??= '"$description"';
      _leaked += now - _baseline;
    }
    _atLastEnd = now;
  }

  static int get pendingOfThisTest =>
      FileStore.pendingOperationsInIsolate - _baseline;

  static String get leakNote => _leaked == 0
      ? ''
      : ' ($_leaked more, never ending, were left running by earlier tests, '
            'first by $_leakedBy; they are not waited for)';
}

/// Runs [body], then [cleanUp], also when [body] throws (T-0096).
///
/// When [body] failed, its error is the one rethrown: a clean-up failure
/// must not replace the test's real failure. The clean-up's error is then
/// printed next to it. When only the clean-up fails, its error is thrown.
@visibleForTesting
Future<void> mcRunThenCleanUp(
  Future<void> Function() body,
  Future<void> Function() cleanUp,
) async {
  Object? error;
  StackTrace? stack;
  try {
    await body();
  } on Object catch (e, s) {
    error = e;
    stack = s;
  }
  try {
    await cleanUp();
  } on Object catch (e, s) {
    if (error == null) {
      rethrow;
    }
    debugPrint(
      'T-0096: the clean-up after the failed test also failed (reported '
      'below the test failure, which is the one thrown): $e\n$s',
    );
  }
  if (error != null) {
    Error.throwWithStackTrace(error, stack!);
  }
}

/// Lets the storage I/O land while the app is still mounted, unmounts the
/// tree, then [mcAwaitStorageIdle] again; each step runs even when the one
/// before it threw, so the storage directory is never deleted under a write
/// in flight (T-0096). The first wait matters: code that awaited the I/O
/// (a sign-out's request after the session file is gone) runs while its
/// widgets and timers can still be pumped, not after the tree is disposed.
/// [unmount] replaces the default `pumpWidget(SizedBox.shrink())` in tests.
@visibleForTesting
Future<void> mcUnmountAndAwaitStorage(
  WidgetTester tester, {
  Future<void> Function()? unmount,
}) => mcRunThenCleanUp(
  () => mcRunThenCleanUp(
    () => mcAwaitStorageIdle(tester),
    unmount ?? () => tester.pumpWidget(const SizedBox.shrink()),
  ),
  () => mcAwaitStorageIdle(tester),
);

/// `pumpAndSettle` for a screen that waits on the app's real file I/O (a
/// sign-in saves the session before the form closes, and its spinner runs
/// meanwhile, so `pumpAndSettle` alone never ends): frames of 100 ms, each
/// after [mcAwaitStorageIdle], until no frame is scheduled and no
/// [FileStore] has anything pending (T-0096).
///
/// How far it gets does not depend on how fast the machine is: every round
/// waits for the I/O to be done, rather than for a number of milliseconds.
/// The storage wait also runs after every frame, before the exit check, so a
/// call a frame queued behind a future of the real zone has started (and
/// landed) before the screen counts as settled.
///
/// It fails after [timeout] of fake time (30 s by default: a screen that
/// needs more is not settling), or after [realLimit] of real time, before a
/// `small` test target's 60 s limit would kill it without a message.
Future<void> mcSettleWithStorageIo(
  WidgetTester tester, {
  Duration timeout = const Duration(seconds: 30),
  Duration realLimit = const Duration(seconds: 30),
}) async {
  const frame = Duration(milliseconds: 100);
  final waited = Stopwatch()..start();
  var left = timeout;
  await mcAwaitStorageIdle(tester);
  while (true) {
    if (left <= Duration.zero || waited.elapsed > realLimit) {
      fail(
        'mcSettleWithStorageIo: the screen did not settle within $timeout '
        'of fake time (${waited.elapsed} of real time)',
      );
    }
    await tester.pump(frame);
    left -= frame;
    await mcAwaitStorageIdle(tester);
    if (!tester.binding.hasScheduledFrame &&
        _StorageLedger.pendingOfThisTest == 0) {
      return;
    }
  }
}

/// `testWidgets` for a test that boots the whole app over its own storage
/// directory (`rootInitializers` or `appRootInitializers`), not an
/// [McTestSession]. After [body], also when it throws, it unmounts the app
/// and lets the storage I/O still running land ([mcAwaitStorageIdle]), inside
/// the test's fake-async zone (T-0096).
///
/// A plain `testWidgets` would end with a write in flight (the session, the
/// flags cache): its next step can only run on a pump, which never comes, and
/// the call already handed to the I/O thread races the file's `tearDown`
/// that deletes the directory (`FileSystemException: Deletion failed`).
/// The `tearDown` still resets the container and deletes the directory.
void mcAppTestWidgets(
  String description,
  WidgetTesterCallback body, {
  Timeout? timeout,
}) => testWidgets(description, (tester) async {
  _StorageLedger.startTest(description);
  try {
    await mcRunThenCleanUp(
      () => body(tester),
      () => mcUnmountAndAwaitStorage(tester),
    );
  } finally {
    _StorageLedger.endTest(description);
  }
}, timeout: timeout);
