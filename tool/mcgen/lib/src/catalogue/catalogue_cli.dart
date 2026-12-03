// `mcgen catalogue list [--group <group>] [--unbuilt]` (T-0087): the
// catalogue's features, one per line as `<module> <archetype> <tree path>`,
// for scripts (the wave driver) that must not parse catalogue.yaml
// themselves. The module is the tree path's last segment, so a renamed row
// (`auth_sign_in` built as `auth_signin`) is listed by its tree name and
// counts as built.

import 'dart:io';

import 'package:args/args.dart';
import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/config.dart';
import 'package:mcgen/src/core/repo.dart';
import 'package:path/path.dart' as p;

int runCatalogue(
  List<String> args, {
  required StringSink out,
  required StringSink err,
  required String cwd,
  String? toolDir,
}) {
  if (args.isEmpty || args.first != 'list') {
    err.writeln('usage: mcgen catalogue list [--group <group>] [--unbuilt]');
    return 64;
  }
  final parser = ArgParser()
    ..addOption('root')
    ..addOption('group')
    ..addFlag('unbuilt', negatable: false);
  final ArgResults opts;
  try {
    opts = parser.parse(args.sublist(1));
  } on FormatException catch (x) {
    err.writeln('mcgen catalogue: ${x.message}');
    return 64;
  }
  final root = opts.option('root') != null
      ? p.normalize(p.absolute(cwd, opts.option('root')))
      : findRepoRoot(cwd);
  if (root == null) {
    err.writeln(
      'mcgen catalogue: no root: pass --root, or run inside a git checkout',
    );
    return 64;
  }
  final Catalogue catalogue;
  try {
    catalogue = Catalogue.load(
      (toolDir == null ? ToolLayout.current() : ToolLayout(toolDir)).dir,
    );
  } on CatalogueError catch (x) {
    err.writeln('mcgen catalogue: $x');
    return 1;
  }
  final group = opts.option('group');
  if (group != null && !catalogue.groups.containsKey(group)) {
    err.writeln(
      'mcgen catalogue: no group "$group" (${catalogue.groups.keys.join(', ')})',
    );
    return 64;
  }
  for (final m in catalogue.modules) {
    if (!m.isFeature) continue;
    if (group != null && m.group != group) continue;
    final built = File(p.join(root, m.treePath, 'pubspec.yaml')).existsSync();
    if (opts.flag('unbuilt') && built) continue;
    out.writeln('${m.module} ${m.archetype} ${m.treePath}');
  }
  return 0;
}
