// The BUILD.bazel of a wiring group `mcgen wire` generates (T-0074): the
// shape of the hand-written groups' (universe_wiring, T-0033). The typed
// routes' go_router_builder parts and the navigators' injectable config are
// committed (tool/gen.sh, ADR-0019), so the library globs `lib/`; every dep
// list is what the files import.

import 'package:mcgen/src/buildgen/dart_scan.dart';
import 'package:mcgen/src/buildgen/merge.dart';
import 'package:mcgen/src/buildgen/starlark.dart';
import 'package:path/path.dart' as p;

class WiringPackage {
  WiringPackage._(this.name, this.dir, this.lib, this.test);

  factory WiringPackage.read(String name, String dir) =>
      WiringPackage._(name, dir, dartFiles(dir, 'lib'), dartFiles(dir, 'test'));

  final String name;
  final String dir;
  final List<DartFile> lib;
  final List<DartFile> test;

  /// The route libraries (a go_router_builder `.g.dart` part), by group name.
  List<(String, String)> get routes => [
    for (final f in lib)
      if (f.path.startsWith('lib/src/routes/') &&
          f.path.endsWith('_routes.dart') &&
          f.hasG)
        (
          p.posix
              .basenameWithoutExtension(f.path)
              .replaceFirst(RegExp(r'_routes$'), ''),
          f.path,
        ),
  ];

  List<String> get navigators => [
    for (final f in lib)
      if (f.path.startsWith('lib/src/navigators/')) f.path,
  ];

  List<String> get tests => [
    for (final f in test)
      if (RegExp(r'^test/[^/]+_test\.dart$').hasMatch(f.path))
        p.posix.basenameWithoutExtension(f.path),
  ];
}

/// [pkg]'s canonical BUILD file, merged with [existing] (ADR-0018).
String wiringBuild(
  WiringPackage pkg,
  BuildFile? existing, {
  required String Function(String package) label,
  required String header,
}) {
  final w = BuildWriter(existing);
  final name = pkg.name;
  List<String> labels(Iterable<String> packages) => [
    for (final x in packages.toSet())
      if (x != name) label(x),
  ]..sort(compareLabels);

  w.add(
    'load:@rules_flutter//flutter:defs.bzl',
    'load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")\n',
    lead: header,
  );
  w.add(
    'package',
    'package(default_visibility = ["//app:__subpackages__"])\n',
  );
  w.add('var:_PKG', '_PKG = "$name"\n');
  w.add('var:_LANG', '_LANG = "3.13"  # the pubspec floor (F-0011)\n');
  final deps = w.kept('var:_DEPS', '_DEPS', {
    ...labels({for (final f in pkg.lib) ...f.packages}),
  });
  w.add('var:_DEPS', w.listVar('_DEPS', deps, keptOf: 'var:_DEPS'));
  w.add(
    'rule:$name',
    'flutter_library(\n'
        '    name = "$name",\n'
        '    package_name = _PKG,\n'
        '    srcs = glob(["lib/**/*.dart"]),\n'
        // The asset tool walks the pubspec graph through each library's own
        // pubspec (rules_flutter >= 0.31, T-0091, plan 06 delta 23).
        '    data = ["pubspec.yaml"],\n'
        '    language_version = _LANG,\n'
        '    deps = _DEPS,\n'
        ')\n',
    lead:
        '\n# The routes\' go_router_builder parts and the injectable config are\n'
        '# committed (tool/gen.sh, ADR-0019).\n',
  );
  // A group the app had by hand already defines its own tests (a rule of
  // the test's name, or the hand region naming it, T-0079): buildgen writes
  // only the others (a generated flow's drift test), each a target of its
  // own. A group wire generated has its tests in one comprehension.
  final hand = existing?.hand ?? '';
  // Only the hand region's statements are the file's own: everything above
  // it is buildgen's, so a test target buildgen wrote is written again.
  final defined = {...?existing?.handKeys};
  final tests = pkg.tests;
  final mine = [
    for (final t in tests)
      if (!defined.contains('rule:$t') && !hand.contains('"$t"')) t,
  ];
  final byHand = mine.length != tests.length || hand.isNotEmpty;
  // `_TEST_DEPS` exists whenever a test target uses it: buildgen's, or the
  // hand region's.
  final usesTestDeps =
      mine.isNotEmpty ||
      hand.contains('_TEST_DEPS') ||
      defined.contains('var:_TEST_DEPS');
  if (tests.isNotEmpty && usesTestDeps) {
    final testDeps = w.kept(
      'var:_TEST_DEPS',
      '_TEST_DEPS',
      {
        ':$name',
        ...labels({for (final f in pkg.test) ...f.packages}),
      },
      minus: deps.toSet(),
    );
    w.add(
      'var:_TEST_DEPS',
      w
          .listVar('_TEST_DEPS', testDeps, keptOf: 'var:_TEST_DEPS')
          .replaceFirst('_TEST_DEPS = [', '_TEST_DEPS = _DEPS + ['),
    );
    if (mine.isEmpty) {
      // Only the hand region's tests: nothing more to write.
    } else if (!byHand) {
      // A comprehension named by its loop variable has no string name.
      w.add(
        'expr:[ flutter_test ( name',
        '[flutter_test(\n'
            '    name = t,\n'
            '    size = "small",\n'
            '    package_name = _PKG,\n'
            '    language_version = _LANG,\n'
            '    main = "test/%s.dart" % t,\n'
            '    deps = _TEST_DEPS,\n'
            ') for t in [\n'
            '${[for (final t in mine) '    "$t",\n'].join()}'
            ']]\n',
      );
    } else {
      for (final t in mine) {
        // T-0094 OPT 2: a generated group's route test renders nothing with
        // real fonts and passed without them (data_probe); other tests keep them.
        final fonts = t == 'generated_routes_test'
            ? ''
            : '    data = ["//utility/mc_ds_theme:fonts"],\n';
        w.add(
          'rule:$t',
          'flutter_test(\n'
              '    name = "$t",\n'
              '    size = "small",\n'
              '    package_name = _PKG,\n'
              '$fonts'
              '    language_version = _LANG,\n'
              '    main = "test/$t.dart",\n'
              '    deps = _TEST_DEPS,\n'
              ')\n',
        );
      }
    }
  }
  return w.finish();
}
