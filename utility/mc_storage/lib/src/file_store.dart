import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:mc_prelude/mc_prelude.dart';

/// A storage failure: unreadable, corrupt or unwritable data.
class StorageFailure implements Exception {
  const StorageFailure(this.key, this.message);
  final String key;
  final String message;

  @override
  String toString() => 'StorageFailure($key): $message';
}

/// Key-value store, one JSON file per key under [directory] (dart:io only,
/// no plugins). Writes go to a temp file and are renamed into place, and
/// writes and deletes of one key are serialised, so a crash or overlapping
/// writes never leave a half-written value.
class FileStore {
  FileStore(this.directory);

  final Directory directory;

  final Map<String, Future<void>> _tails = <String, Future<void>>{};
  int _tempCounter = 0;
  int _pending = 0;
  static int _pendingInIsolate = 0;

  /// How many [read], [write] and [delete] calls of this store have not
  /// completed yet, counting those still queued behind an earlier write or
  /// delete of their key. It rises when the call is made and falls once its
  /// future has its result, so 0 means no asynchronous I/O of this store is
  /// running or waiting to start (the synchronous calls never count).
  int get pendingOperations => _pending;

  /// [pendingOperations] of every store in this isolate, summed: also the
  /// stores no container has published yet (the root container's, while
  /// boot reads the saved session) and those a flow or a test made itself.
  ///
  /// For widget tests (T-0096): a `testWidgets` body runs on fake time, where
  /// real I/O moves on only between pumps, so it cannot await the I/O, and
  /// it must not delete the storage directory under it. It pumps until this
  /// is 0 instead of guessing from the clock or from the directory.
  ///
  /// Counted only while asserts are enabled (debug builds, `flutter test`,
  /// `dart test`): a profile or release build makes the call directly and
  /// both counts stay 0.
  static int get pendingOperationsInIsolate => _pendingInIsolate;

  /// Whether this isolate runs with asserts (decided once).
  static final bool _counting = () {
    var asserts = false;
    assert(asserts = true, 'only evaluated with asserts enabled');
    return asserts;
  }();

  Future<T> _counted<T>(Future<T> Function() operation) {
    if (!_counting) {
      return operation();
    }
    _pending++;
    _pendingInIsolate++;
    void done() {
      _pending--;
      _pendingInIsolate--;
    }

    final Future<T> result;
    try {
      result = operation();
    } on Object {
      done();
      rethrow;
    }
    return result.whenComplete(done);
  }

  /// Hex of the UTF-8 key: safe on case-insensitive file systems.
  File _file(String key) {
    final hex = utf8
        .encode(key)
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    return File('${directory.path}/$hex.json');
  }

  Future<T> _serialised<T>(String key, Future<T> Function() action) {
    final previous = _tails[key] ?? Future<void>.value();
    final run = previous.then((_) => action());
    final tail = run.then<void>((_) {}, onError: (Object _) {});
    _tails[key] = tail;
    unawaited(
      tail.whenComplete(() {
        if (identical(_tails[key], tail)) {
          _tails.remove(key);
        }
      }),
    );
    return run;
  }

  /// Writes [value] (any JSON-encodable value) under [key].
  Future<Result<void, StorageFailure>> write(String key, Object? value) =>
      _counted(
        () => _serialised(key, () async {
          try {
            await directory.create(recursive: true);
            final target = _file(key);
            final temp = File('${target.path}.${_tempCounter++}.tmp');
            await temp.writeAsString(jsonEncode(value), flush: true);
            await temp.rename(target.path);
            return success<void, StorageFailure>(null);
          } on Object catch (e) {
            return failure<void, StorageFailure>(
              StorageFailure(key, 'write failed: $e'),
            );
          }
        }),
      );

  /// Whether a value is saved under [key], without any asynchronous I/O (a
  /// file that exists may still be corrupt). For boot code that must not
  /// await real I/O.
  bool existsSync(String key) => _file(key).existsSync();

  /// The value under [key]; success(null) when absent, a failure when the
  /// file is corrupt.
  Future<Result<Object?, StorageFailure>> read(String key) =>
      _counted(() => _read(key));

  Future<Result<Object?, StorageFailure>> _read(String key) async {
    try {
      return success(jsonDecode(await _file(key).readAsString()));
    } on PathNotFoundException {
      return success(null);
    } on Object catch (e) {
      return failure(StorageFailure(key, 'corrupt or unreadable: $e'));
    }
  }

  /// The value under [key], read synchronously: success(null) when absent, a
  /// failure when the file is corrupt or unreadable (T-0063).
  ///
  /// For a small value that must be known before the first frame (the
  /// appearance) and for code that runs under fake time, where an
  /// asynchronous read would never complete. Use one style per key: a key
  /// written with [writeSync] is read with [readSync].
  Result<Object?, StorageFailure> readSync(String key) {
    try {
      return success(jsonDecode(_file(key).readAsStringSync()));
    } on PathNotFoundException {
      return success(null);
    } on Object catch (e) {
      return failure(StorageFailure(key, 'corrupt or unreadable: $e'));
    }
  }

  /// Writes [value] under [key] synchronously, through a temp file renamed
  /// into place, as [write] does (T-0063).
  ///
  /// When it returns, the value is on disk or the failure is returned: no
  /// write is left running, so nothing can race a later delete of
  /// [directory]. Only for small values (it blocks the isolate for the
  /// duration of the I/O). Do not mix it with [write] for the same key: an
  /// asynchronous write queued earlier could land after it.
  Result<void, StorageFailure> writeSync(String key, Object? value) {
    try {
      directory.createSync(recursive: true);
      final target = _file(key);
      final temp = File('${target.path}.${_tempCounter++}.tmp');
      try {
        temp
          ..writeAsStringSync(jsonEncode(value), flush: true)
          ..renameSync(target.path);
      } on Object {
        if (temp.existsSync()) {
          temp.deleteSync();
        }
        rethrow;
      }
      return success(null);
    } on Object catch (e) {
      return failure(StorageFailure(key, 'write failed: $e'));
    }
  }

  /// Removes [key]; deleting an absent key succeeds.
  Future<Result<void, StorageFailure>> delete(String key) => _counted(
    () => _serialised(key, () async {
      try {
        await _file(key).delete();
        return success<void, StorageFailure>(null);
      } on PathNotFoundException {
        return success<void, StorageFailure>(null);
      } on Object catch (e) {
        return failure<void, StorageFailure>(
          StorageFailure(key, 'delete failed: $e'),
        );
      }
    }),
  );
}
