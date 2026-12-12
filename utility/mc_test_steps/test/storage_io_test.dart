// T-0096: `mcFinishStorageIo` (the step "the app finishes writing to
// storage") returns only once the app's storage I/O is done, however long one
// I/O call takes. It used to return after 50 ms without a change in the
// storage directory, which a single slow call on a loaded machine outlasts.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_storage/mc_storage.dart';
import 'package:mc_test_steps/storage_io.dart';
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

void main() {
  mcTestWidgets('T-0096-AC3 mcFinishStorageIo waits for a write whose I/O '
      'starts after a long quiet spell, and the code that awaited it runs', (
    tester,
  ) async {
    final store = FileStore(
      _SlowDirectory(
        McTestSession.current.storageDirectory,
        const Duration(milliseconds: 600),
      ),
    );
    await initializeDIContainer([
      McDIInitializer((getIt, _) => getIt.registerSingleton<FileStore>(store)),
    ]);
    final saved = <String>[];
    unawaited(store.write('k', 'v').then((_) => saved.add('k')));

    var pumps = 0;
    await mcFinishStorageIo(tester, afterEachPump: () => pumps++);

    expect(saved, ['k'], reason: 'the write finished and its caller resumed');
    expect(store.pendingOperations, 0);
    expect(store.readSync('k').getOrNull(), 'v');
    expect(pumps, greaterThan(0), reason: 'afterEachPump ran');
  });
}
