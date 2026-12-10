// The test libraries are split into one Bazel target per public library
// (T-0094 OPT 3): `mc_test_steps` (one per step) and `mc_test_utils` (one per
// seam). A test that imported a barrel depended on all of it, so an edit to
// any step or utility re-ran every test that used one; a test that imports
// the libraries it uses depends on those only.
//
// [SplitImports.rewrite] replaces an import of such a barrel with imports of
// the libraries whose names the file uses. Every Dart file mcgen emits goes
// through it, and `mcgen split-imports` applies it to hand-written files, so
// a generated file and its module on disk agree by construction.

import 'dart:io';

import 'package:mcgen/src/core/repo.dart';
import 'package:mcgen/src/core/split_libraries.dart';
import 'package:mcgen/src/emit/common/barrel_scan.dart';
import 'package:path/path.dart' as p;

/// A split package: its directory and where its public libraries are.
class SplitPackage {
  const SplitPackage(this.name, this.dir, {this.depth = 1});

  final String name;

  /// Root-relative.
  final String dir;

  /// 1: `lib/<library>.dart`; 2: also `lib/<group>/<library>.dart`.
  final int depth;

  String get barrel => 'package:$name/$name.dart';
}

/// The split packages (mcgen buildgen's `splitPackages` maps their imports to
/// the per-library targets).
const splitPackages = [
  SplitPackage('mc_test_steps', 'utility/mc_test_steps', depth: 2),
  SplitPackage('mc_test_utils', 'utility/mc_test_utils'),
];

final RegExp _barrelImport = RegExp(
  r"""^import '(package:[a-z_]+/[a-z_]+\.dart)'( as (\w+))?;\n""",
  multiLine: true,
);

/// [dart] without its comments and string literals, in one pass (names in
/// prose and test descriptions are no use of a library). A string becomes
/// `''`, followed by the code of its interpolations (`${...}`, `$name`),
/// which is scanned the same way. A `//` or `/*` inside a string is the
/// string's (`'test/**/*.dart'`, `'https://x'`), and a quote inside a comment
/// is the comment's. Block comments nest, as in Dart.
String codeOf(String dart) {
  final out = StringBuffer();
  var i = 0;
  final n = dart.length;
  bool at(String s) => dart.startsWith(s, i);
  while (i < n) {
    if (at('//')) {
      while (i < n && dart[i] != '\n') {
        i++;
      }
      out.write(' ');
      continue;
    }
    if (at('/*')) {
      var depth = 0;
      while (i < n) {
        if (at('/*')) {
          depth++;
          i += 2;
        } else if (at('*/')) {
          depth--;
          i += 2;
          if (depth == 0) break;
        } else {
          i++;
        }
      }
      out.write(' ');
      continue;
    }
    final raw =
        dart[i] == 'r' &&
        i + 1 < n &&
        (dart[i + 1] == "'" || dart[i + 1] == '"') &&
        (i == 0 || !RegExp(r'[\w$]').hasMatch(dart[i - 1]));
    final q = raw ? i + 1 : i;
    if (q < n && (dart[q] == "'" || dart[q] == '"')) {
      i = _string(dart, q, raw, out);
      continue;
    }
    out.write(dart[i]);
    i++;
  }
  return '$out';
}

/// Skips the string literal whose opening quote is at [q]; writes `''` and
/// its interpolations' code to [out]; returns the index after it.
int _string(String dart, int q, bool raw, StringBuffer out) {
  final n = dart.length;
  final quote = dart[q];
  final triple = dart.startsWith(quote * 3, q);
  final close = triple ? quote * 3 : quote;
  var i = q + close.length;
  final interp = StringBuffer();
  while (i < n) {
    if (dart.startsWith(close, i)) {
      i += close.length;
      break;
    }
    final c = dart[i];
    if (!triple && c == '\n') break; // unterminated: stop at the line end
    if (!raw && c == r'\') {
      i += 2;
      continue;
    }
    if (!raw && c == r'$' && i + 1 < n) {
      if (dart[i + 1] == '{') {
        // `${ expr }`: find the matching brace, skipping nested strings.
        var depth = 0;
        final start = i + 2;
        var j = i + 1;
        while (j < n) {
          final d = dart[j];
          if (d == "'" || d == '"') {
            j = _string(dart, j, false, StringBuffer());
            continue;
          }
          if (d == '{') depth++;
          if (d == '}') {
            depth--;
            if (depth == 0) break;
          }
          j++;
        }
        interp
          ..write(' ')
          ..write(codeOf(dart.substring(start, j < n ? j : n)));
        i = j + 1;
        continue;
      }
      final m = RegExp(r'[A-Za-z_]\w*').matchAsPrefix(dart, i + 1);
      if (m != null) {
        interp
          ..write(' ')
          ..write(m[0]);
        i = m.end;
        continue;
      }
    }
    i++;
  }
  out
    ..write("''")
    ..write(interp);
  return i;
}

class SplitImports {
  const SplitImports(this.libraries);

  /// Reads the split packages' public libraries under [repoRoot].
  factory SplitImports.scan(String repoRoot, [List<SplitPackage>? packages]) {
    final out = <String, Map<String, Set<String>>>{};
    for (final pkg in packages ?? splitPackages) {
      final lib = Directory(p.join(repoRoot, pkg.dir, 'lib'));
      if (!lib.existsSync()) continue;
      final libs = <String, Set<String>>{};
      for (final e in lib.listSync(recursive: true)) {
        if (e is! File || !e.path.endsWith('.dart')) continue;
        final rel = p.posix.joinAll(
          p.split(p.relative(e.path, from: lib.path)),
        );
        final parts = rel.split('/');
        if (parts.length > pkg.depth || parts.first == 'src') continue;
        if (rel == '${pkg.name}.dart') continue;
        libs['package:${pkg.name}/$rel'] = exportedNames(e.path, repoRoot);
      }
      out[pkg.barrel] = libs;
    }
    return SplitImports(out);
  }

  /// Barrel URI -> (library URI -> the names it exports).
  final Map<String, Map<String, Set<String>>> libraries;

  /// [dart] with each import of a split barrel replaced by the libraries of
  /// it the file uses, in the barrel's place and sorted (they share its
  /// `package:<name>/` prefix, so `directives_ordering` still holds). A file
  /// that uses none of a barrel keeps the import (an unused import is the
  /// analyzer's to report). Other imports are untouched.
  String rewrite(String dart) {
    final matches = [
      for (final m in _barrelImport.allMatches(dart))
        if (libraries.containsKey(m[1])) m,
    ];
    if (matches.isEmpty) return dart;
    final code = codeOf(dart);
    final present = {
      for (final m in _barrelImport.allMatches(dart)) '${m[1]}|${m[3] ?? ''}',
    };
    final b = StringBuffer();
    var at = 0;
    for (final m in matches) {
      final prefix = m[3];
      final used = <String>[
        for (final MapEntry(key: uri, value: names) in libraries[m[1]]!.entries)
          if (names.any(
            (n) => RegExp(
              prefix == null
                  ? '(?<![\\w\$.])${RegExp.escape(n)}(?![\\w\$])'
                  : '(?<![\\w\$.])${RegExp.escape(prefix)}\\.${RegExp.escape(n)}(?![\\w\$])',
            ).hasMatch(code),
          ))
            if (!present.contains('$uri|${prefix ?? ''}')) uri,
      ]..sort();
      b.write(dart.substring(at, m.start));
      if (used.isEmpty) {
        b.write(m[0]);
      } else {
        for (final uri in used) {
          b.write("import '$uri'${prefix == null ? '' : ' as $prefix'};\n");
        }
      }
      at = m.end;
    }
    b.write(dart.substring(at));
    return '$b';
  }
}

/// Whether a file is the generated output of tool/gen.sh (ADR-0019), which
/// tool/gen.sh's own BDD generator writes; `split-imports` leaves it alone.
bool _generatedBdd(String rel) =>
    RegExp(r'/test/feature/[^/]+_test\.dart$').hasMatch(rel) ||
    rel.endsWith('/test/feature/bdd_test_main.dart');

/// `mcgen split-imports [--check] [--root <dir>] <dir>...`: rewrites (or,
/// with --check, lists) the hand-written `.dart` files under the given
/// directories whose imports of a split barrel [SplitImports.rewrite] would
/// change (the barrels export and import nothing; the generated BDD tests
/// are tool/gen.sh's and skipped). Exit 0 when nothing changes (or after writing), 1 when --check
/// finds a file to change, 64 on bad usage.
int runSplitImports(
  List<String> args, {
  required StringSink out,
  required StringSink err,
  required String cwd,
}) {
  var check = false;
  String? rootArg;
  final dirs = <String>[];
  for (var i = 0; i < args.length; i++) {
    final a = args[i];
    if (a == '--check') {
      check = true;
    } else if (a == '--root' && i + 1 < args.length) {
      rootArg = args[++i];
    } else if (a.startsWith('-')) {
      err.writeln('mcgen split-imports: unknown option $a');
      return 64;
    } else {
      dirs.add(a);
    }
  }
  final root = rootArg != null
      ? p.normalize(p.absolute(cwd, rootArg))
      : findRepoRoot(cwd);
  if (root == null || dirs.isEmpty) {
    err.writeln(
      'usage: mcgen split-imports [--check] [--root <dir>] <dir>...',
    );
    return 64;
  }
  const split = SplitImports(splitLibraries);
  final changed = <String>[];
  for (final d in dirs) {
    final top = Directory(p.normalize(p.absolute(cwd, d)));
    if (!top.existsSync()) {
      err.writeln('mcgen split-imports: no directory $d');
      return 64;
    }
    final files = [
      for (final e in top.listSync(recursive: true, followLinks: false))
        // Hidden directories below [top] (`.dart_tool`) are skipped; the
        // path above it may have some (a worktree under `.claude/`).
        if (e is File &&
            e.path.endsWith('.dart') &&
            !p
                .split(p.relative(e.path, from: top.path))
                .any((s) => s.startsWith('.') && s.length > 1))
          e,
    ]..sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      final rel = p.posix.joinAll(p.split(p.relative(f.path, from: root)));
      if (_generatedBdd('/$rel')) continue;
      final before = f.readAsStringSync();
      final after = split.rewrite(before);
      if (after == before) continue;
      changed.add(rel);
      if (!check) f.writeAsStringSync(after);
    }
  }
  for (final c in changed) {
    out.writeln(c);
  }
  return check && changed.isNotEmpty ? 1 : 0;
}
