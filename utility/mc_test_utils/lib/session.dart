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

  Future<void> _finish(WidgetTester tester) async {
    try {
      // Unmount first, so flows dispose their child containers.
      await tester.pumpWidget(const SizedBox.shrink());
      // Then let the storage I/O still running land (a session or cache
      // write the screen did not wait for): deleting the directory under it
      // fails, or it recreates a file there (T-0096).
      await mcAwaitStorageIdle(tester);
    } finally {
      debugDefaultTargetPlatformOverride = null;
      tester.view.reset();
      _current = null;
      await resetDIContainer();
      if (storageDirectory.existsSync()) {
        storageDirectory.deleteSync(recursive: true);
      }
    }
  }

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
      try {
        await session._setUp(tester);
        await session.guard(() => body(tester));
      } finally {
        await session._finish(tester);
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
        '${FileStore.pendingOperationsInIsolate} FileStore calls pending '
        '(also counted: a call an earlier test left running, which never '
        'ends once its test is over)',
      );
    }
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1)),
    );
    await tester.pump();
    afterEachPump?.call();
    quietRounds = FileStore.pendingOperationsInIsolate == 0
        ? quietRounds + 1
        : 0;
  }
}

/// `pumpAndSettle` for a screen that waits on the app's real file I/O (a
/// sign-in saves the session before the form closes, and its spinner runs
/// meanwhile, so `pumpAndSettle` alone never ends): frames of 100 ms, each
/// after [mcAwaitStorageIdle], until no frame is scheduled and no
/// [FileStore] has anything pending (T-0096).
///
/// How far it gets does not depend on how fast the machine is: every round
/// waits for the I/O to be done, rather than for a number of milliseconds.
/// It fails after [timeout] of fake time, as `pumpAndSettle` does.
Future<void> mcSettleWithStorageIo(
  WidgetTester tester, {
  Duration timeout = const Duration(minutes: 10),
}) async {
  const frame = Duration(milliseconds: 100);
  var left = timeout;
  do {
    if (left <= Duration.zero) {
      fail('mcSettleWithStorageIo: the screen did not settle within $timeout');
    }
    await mcAwaitStorageIdle(tester);
    await tester.pump(frame);
    left -= frame;
  } while (tester.binding.hasScheduledFrame ||
      FileStore.pendingOperationsInIsolate > 0);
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
  try {
    await body(tester);
  } finally {
    await tester.pumpWidget(const SizedBox.shrink());
    await mcAwaitStorageIdle(tester);
  }
}, timeout: timeout);
