// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

// Conformance of the package's shape (plan 01 §3.3), not a test of feature
// behaviour: R4 (the barrel), R15 (generators read Flutter-free files).
import 'dart:io';

import 'package:test/test.dart';

/// A path in this package: the test runs in the package's directory (rules_dart
/// >= 0.29, T-0091), under Bazel (`pure_srcs.txt` is a genrule output there)
/// and under `dart test`.
String _path(String rel) => rel;

/// One export directive, in either quote style, with an optional `show`.
final RegExp _export = RegExp(
  r'''export\s+(['"])([^'"]+)\1\s*(show\s+([^;]+))?;''',
  multiLine: true,
);

/// Any export directive at all, to check [_export] understood each one.
final RegExp _anyExport = RegExp(r'^\s*export\b', multiLine: true);

/// A Flutter import or export, in either quote style.
final RegExp _flutter = RegExp(
  r'''(import|export)\s+['"](package:flutter[a-z_]*/|dart:ui)''',
);

List<String> _pureSrcs() =>
    File(_path('test/architecture/pure_srcs.txt'))
        .readAsLinesSync()
        .where((l) => l.trim().isNotEmpty)
        .toList();

void main() {
  test('F068 the barrel exports only the flow, the navigator and their '
      'argument types, each with show', () {
    final barrel = File(_path('lib/library_collection_stats.dart'))
        .readAsStringSync();
    final exports = _export.allMatches(barrel).toList();

    expect(exports, isNotEmpty);
    expect(
      exports,
      hasLength(_anyExport.allMatches(barrel).length),
      reason: 'every export directive is one this check understands',
    );
    final shown = <String>{};
    for (final e in exports) {
      expect(
        e.group(3),
        isNotNull,
        reason: '${e.group(2)} exports without show',
      );
      shown.addAll(e.group(4)!.split(',').map((s) => s.trim()));
      expect(e.group(2), startsWith('package:library_collection_stats/src/'));
    }
    expect(shown, {
      'LibraryCollectionStatsFlow',
      'LibraryCollectionStatsNavigator',
      'VolumeId',
      'ShelfId',
      'FavouriteId',
    });
    expect(
      RegExp(r'^library\b', multiLine: true).hasMatch(barrel),
      isFalse,
      reason: 'no library directive',
    );
  });

  test('F068 every file a generator reads imports no Flutter (R15)', () {
    final files = _pureSrcs();
    expect(files, hasLength(greaterThan(18)));
    for (final f in files) {
      final source = File(_path(f)).readAsStringSync();
      expect(_flutter.hasMatch(source), isFalse, reason: '$f imports Flutter');
    }
  });

  test('F068 the checks read both quote styles '
      '(controls)', () {
    expect(_flutter.hasMatch('import "package:flutter/widgets.dart";'), isTrue);
    expect(_flutter.hasMatch("import 'package:flutter/widgets.dart';"), isTrue);
    expect(_flutter.hasMatch('export "dart:ui";'), isTrue);
    expect(_flutter.hasMatch("import 'package:flutter_bloc/x.dart';"), isTrue);
    expect(_flutter.hasMatch("import 'package:freezed/x.dart';"), isFalse);

    final e = _export.firstMatch('export "package:x/src/a.dart" show A, B;')!;
    expect(e.group(2), 'package:x/src/a.dart');
    expect(e.group(4), 'A, B');
    expect(_export.hasMatch('export "package:x/a.dart\';'), isFalse);
  });
}
