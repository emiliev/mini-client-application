// The `mcgen fixtures [--check]` command (T-0087).

import 'package:args/args.dart';
import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/config.dart';
import 'package:mcgen/src/core/format.dart';
import 'package:mcgen/src/core/repo.dart';
import 'package:mcgen/src/fixtures/fixtures_gen.dart';
import 'package:path/path.dart' as p;

/// Runs `mcgen fixtures` with [args] (what follows the command).
int runFixtures(
  List<String> args, {
  required StringSink out,
  required StringSink err,
  required String cwd,
  String? dartExecutable,
  String? toolDir,
}) {
  final parser = ArgParser()
    ..addOption('root')
    ..addFlag('check', negatable: false);
  final ArgResults opts;
  try {
    opts = parser.parse(args);
  } on FormatException catch (x) {
    err.writeln('mcgen fixtures: ${x.message}');
    return 64;
  }
  if (opts.rest.isNotEmpty) {
    err.writeln(
      'mcgen fixtures: takes no arguments besides --root and --check',
    );
    return 64;
  }
  final root = opts.option('root') != null
      ? p.normalize(p.absolute(cwd, opts.option('root')))
      : findRepoRoot(cwd);
  if (root == null) {
    err.writeln(
      'mcgen fixtures: no root: pass --root, or run inside a git checkout',
    );
    return 64;
  }
  final tool = toolDir == null ? ToolLayout.current() : ToolLayout(toolDir);
  try {
    final catalogue = Catalogue.load(tool.dir);
    final files = renderFixtures(
      catalogue,
      root,
      DartFormatter(tool.loadConfig(), dartExecutable: dartExecutable),
    );
    final check = opts.flag('check');
    final stale = writeFixtures(files, root, check: check);
    for (final s in stale) {
      final orphan = s.endsWith('(no resource renders it)');
      out.writeln(
        check ? '$s: out of date' : (orphan ? '$s: deleted' : '$s: written'),
      );
    }
    out.writeln(
      'mcgen fixtures: ${files.length} file(s), ${stale.length} '
      '${check ? 'out of date' : 'written'}',
    );
    return check && stale.isNotEmpty ? 1 : 0;
  } on CatalogueError catch (x) {
    err.writeln('mcgen fixtures: $x');
    return 1;
  } on FormatError catch (x) {
    err.writeln('mcgen fixtures: ${x.message}');
    return 1;
  }
}
