import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/session.dart';

/// Lets the app's real file I/O (`mc_storage`) run to the end inside a
/// `testWidgets` body, without settling the screen.
///
/// It pumps, with short rounds of real time in between, until the root
/// container's `FileStore` has no read, write or delete pending
/// (`mcAwaitStorageIdle`), so a chain of queued writes (each a read, a write
/// and a rename) also finishes. It used to wait until the storage directory
/// had not changed for 50 ms, which returned early whenever one I/O call took
/// longer than that on a loaded machine (T-0096, F-0098).
///
/// [afterEachPump] runs after every pump, so a caller can check what the
/// screen shows while the I/O lands (a state that must never show).
Future<void> mcFinishStorageIo(
  WidgetTester tester, {
  void Function()? afterEachPump,
}) => mcAwaitStorageIdle(tester, afterEachPump: afterEachPump);
