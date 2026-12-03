// The `mcgen spec synth` command (T-0087).
//
//   mcgen spec synth [--seed N] [--force] [--stdout] <module>...
//   mcgen spec synth [--seed N] [--force] --group <domain group>
//
// Writes `<tree path>/mcgen.yaml` for each catalogue feature named (or each
// feature of the group that is not built yet), and the owned first writes of
// an archetype without a skeleton. An existing spec is never overwritten
// without --force. --seed replaces the module's default seed.

import 'dart:io';

import 'package:args/args.dart';
import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/config.dart';
import 'package:mcgen/src/core/format.dart';
import 'package:mcgen/src/core/repo.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:path/path.dart' as p;

int runSpecSynth(
  List<String> args, {
  required StringSink out,
  required StringSink err,
  required String cwd,
  String? toolDir,
  String? dartExecutable,
}) {
  final parser = ArgParser()
    ..addOption('root')
    ..addOption('seed')
    ..addOption('group')
    ..addFlag('force', negatable: false)
    ..addFlag('stdout', negatable: false);
  final ArgResults opts;
  try {
    opts = parser.parse(args);
  } on FormatException catch (x) {
    err.writeln('mcgen spec synth: ${x.message}');
    return 64;
  }
  final group = opts.option('group');
  if ((group == null) == opts.rest.isEmpty) {
    err.writeln('mcgen spec synth: name modules or one --group, not both');
    return 64;
  }
  final seedText = opts.option('seed');
  final seed = seedText == null ? null : int.tryParse(seedText);
  if (seedText != null && seed == null) {
    err.writeln('mcgen spec synth: --seed takes an integer (0x... for hex)');
    return 64;
  }
  final root = opts.option('root') != null
      ? p.normalize(p.absolute(cwd, opts.option('root')))
      : findRepoRoot(cwd);
  if (root == null) {
    err.writeln(
      'mcgen spec synth: no root: pass --root, or run inside a git checkout',
    );
    return 64;
  }
  final tool = toolDir == null ? ToolLayout.current() : ToolLayout(toolDir);
  final Catalogue catalogue;
  try {
    catalogue = Catalogue.load(tool.dir);
  } on CatalogueError catch (x) {
    err.writeln('mcgen spec synth: $x');
    return 1;
  }
  final globalSeed = tool.loadConfig().globalSeed;
  final List<CatalogueModule> targets;
  if (group != null) {
    if (!catalogue.groups.containsKey(group)) {
      err.writeln(
        'mcgen spec synth: no group "$group" (${catalogue.groups.keys.join(', ')})',
      );
      return 64;
    }
    targets = [
      for (final m in catalogue.modules)
        if (m.group == group &&
            !File(p.join(root, m.treePath, 'pubspec.yaml')).existsSync())
          m,
    ];
  } else {
    targets = [];
    for (final name in opts.rest) {
      final m = catalogue.byModule(name);
      if (m == null) {
        err.writeln('mcgen spec synth: "$name" is not in catalogue.yaml');
        return 64;
      }
      targets.add(m);
    }
  }
  var rc = 0;
  for (final m in targets) {
    final SynthResult result;
    try {
      result = synthesise(
        catalogue,
        m,
        seed ?? defaultSeed(globalSeed, m.module),
      );
    } on SynthError catch (x) {
      err.writeln('mcgen spec synth: $x');
      rc = 1;
      continue;
    }
    if (opts.flag('stdout')) {
      out.write(result.text);
      continue;
    }
    final dir = p.join(root, m.treePath);
    final spec = File(p.join(dir, 'mcgen.yaml'));
    if (spec.existsSync() && !opts.flag('force')) {
      err.writeln(
        'mcgen spec synth: ${m.treePath}/mcgen.yaml exists; pass --force to replace it',
      );
      rc = 1;
      continue;
    }
    // Format the owned first writes before anything is written: a formatter
    // failure must not leave a spec without its owned files, which the next
    // run would keep as "exists" (T-0087 review). The spec comes last.
    final dart = {
      for (final e in result.ownedFiles.entries)
        if (e.key.endsWith('.dart')) e.key: e.value,
    };
    final Map<String, String> formatted;
    try {
      formatted = {
        ...result.ownedFiles,
        ...DartFormatter(
          tool.loadConfig(),
          dartExecutable: dartExecutable,
        ).formatAll(dart),
      };
      formatted.forEach((rel, text) {
        final f = File(p.join(dir, rel));
        if (f.existsSync()) return;
        f.parent.createSync(recursive: true);
        f.writeAsStringSync(text);
        out.writeln('${m.treePath}/$rel: written (owned first write)');
      });
      spec.parent.createSync(recursive: true);
      spec.writeAsStringSync(result.text);
    } on FormatError catch (x) {
      err.writeln('mcgen spec synth: ${m.treePath}: ${x.message}');
      rc = 1;
      continue;
    } on ProcessException catch (x) {
      err.writeln(
        'mcgen spec synth: ${m.treePath}: cannot run dart format: ${x.message}',
      );
      rc = 1;
      continue;
    } on FileSystemException catch (x) {
      err.writeln('mcgen spec synth: ${m.treePath}: ${x.message}: ${x.path}');
      rc = 1;
      continue;
    }
    out.writeln('${m.treePath}/mcgen.yaml: written (${m.archetype})');
    for (final h in result.handWork) {
      out.writeln('${m.treePath}: needs hand work: $h');
    }
  }
  return rc;
}
