// The mcgen command line (plan 02 section 2.1).
//
// Exit codes: 0 ok; 1 problems found (lint errors, drift, a `--check` diff);
// 3 a command that is not implemented yet; 64 usage.

import 'dart:io';

import 'package:args/args.dart';
import 'package:mcgen/src/analyze/analyze.dart';
import 'package:mcgen/src/archetypes.dart' as registry;
import 'package:mcgen/src/buildgen/buildgen.dart';
import 'package:mcgen/src/catalogue/catalogue_cli.dart';
import 'package:mcgen/src/core/archetype.dart';
import 'package:mcgen/src/core/brick.dart';
import 'package:mcgen/src/core/check.dart';
import 'package:mcgen/src/core/config.dart';
import 'package:mcgen/src/core/diagnostics.dart';
import 'package:mcgen/src/core/format.dart';
import 'package:mcgen/src/core/generator.dart';
import 'package:mcgen/src/core/lint.dart';
import 'package:mcgen/src/core/manifest.dart';
import 'package:mcgen/src/core/repo.dart';
import 'package:mcgen/src/core/spec/schema_validator.dart';
import 'package:mcgen/src/core/spec/spec.dart';
import 'package:mcgen/src/core/split_imports.dart';
import 'package:mcgen/src/core/writer.dart';
import 'package:mcgen/src/fixtures/fixtures_cli.dart';
import 'package:mcgen/src/spec_synth/synth_cli.dart';
import 'package:mcgen/src/wire/wire.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

const _notYet = {
  'owners': 'P2-08',
  'new': 'P2-08',
  'stats': 'P2-09',
  'synth': 'P2-15',
};

const _usage = '''
usage: mcgen <command> [options]

  spec lint [--all] [<module|path>...]     schema + semantic checks
  gen [--check] [--force] <module|path>... render modules (--check: dry run, exit 1 on any diff)
  gen --out <dir> <module|path>            render one module into an empty directory
  gen [--no-analyze] ...                   gen runs the analyzer over what it writes (P-129); skip it when you analyse yourself
  gen [--no-codegen] ...                   gen runs tool/gen.sh on the modules it writes (ADR-0019: generated code is committed)
  check [--all] [<module|path>...]         drift: hand edits, stale manifests, keep damage
  wire [--check] [--force] [--refresh-owned] [<dir>...]
                                           the shared app glue, from every spec (plan 02 section 2.8);
                                           with package dirs, only their flow scopes
  buildgen [--check] [--adopt] [<dir>...]  BUILD.bazel of every covered package (ADR-0018)
  spec synth [--seed N] [--force] (<module>... | --group <group>)
                                           a spec from its catalogue entry (T-0087)
  fixtures [--check]                       the catalogue resources' mocked domains (T-0087)
  catalogue list [--group <g>] [--unbuilt] the catalogue's features: module, archetype, tree path
  split-imports [--check] <dir>...         imports of the split test libraries' barrels -> the
                                           libraries each file uses (T-0094 OPT 3)

  not yet: owners, new (P2-08), stats (P2-09), synth (P2-15)

common options:
  --root <dir>   the tree to work on (default: the git root above the working directory)
''';

/// Runs mcgen with [args]. [cwd] defaults to the process's working
/// directory; [dartExecutable] to the running VM (used for `dart format`).
int runMcgen(
  List<String> args, {
  StringSink? out,
  StringSink? err,
  String? cwd,
  String? dartExecutable,
  Map<String, Archetype>? archetypes,
  String? toolDir,
}) {
  final o = out ?? stdout;
  final e = err ?? stderr;
  final workDir = cwd ?? Directory.current.path;
  if (args.isEmpty ||
      args.first == 'help' ||
      args.first == '--help' ||
      args.first == '-h') {
    (args.isEmpty ? e : o).write(_usage);
    return args.isEmpty ? 64 : 0;
  }
  final command = args.first;
  // T-0087: `spec synth` and `fixtures` live in their own files.
  if (command == 'spec' && args.length > 1 && args[1] == 'synth') {
    return runSpecSynth(
      args.sublist(2),
      out: o,
      err: e,
      cwd: workDir,
      toolDir: toolDir,
      dartExecutable: dartExecutable,
    );
  }
  if (command == 'catalogue') {
    return runCatalogue(
      args.sublist(1),
      out: o,
      err: e,
      cwd: workDir,
      toolDir: toolDir,
    );
  }
  if (command == 'fixtures') {
    return runFixtures(
      args.sublist(1),
      out: o,
      err: e,
      cwd: workDir,
      dartExecutable: dartExecutable,
      toolDir: toolDir,
    );
  }
  if (command == 'split-imports') {
    return runSplitImports(args.sublist(1), out: o, err: e, cwd: workDir);
  }
  if (_notYet.containsKey(command)) {
    e.writeln('mcgen $command: not yet (${_notYet[command]})');
    return 3;
  }
  final parser = ArgParser()
    ..addOption('root')
    ..addFlag('all', negatable: false);
  final rest = switch (command) {
    'spec' when args.length > 1 && args[1] == 'lint' => args.sublist(2),
    'gen' || 'check' || 'wire' || 'buildgen' => args.sublist(1),
    _ => null,
  };
  if (rest == null) {
    e
      ..writeln('mcgen: unknown command "${args.join(' ')}"')
      ..write(_usage);
    return 64;
  }
  if (command == 'wire' || command == 'buildgen') {
    parser.addFlag('check', negatable: false);
    if (command == 'buildgen') parser.addFlag('adopt', negatable: false);
    if (command == 'wire') {
      parser
        ..addFlag('force', negatable: false)
        // T-0087: rewrite the navigator skeletons nobody edited.
        ..addFlag('refresh-owned', negatable: false);
    }
  }
  if (command == 'gen') {
    parser
      ..addFlag('check', negatable: false)
      ..addFlag('force', negatable: false)
      ..addFlag('analyze', defaultsTo: true)
      ..addFlag('codegen', defaultsTo: true)
      ..addOption('out')
      ..addOption('bricks', hide: true);
  }
  final ArgResults opts;
  try {
    opts = parser.parse(rest);
  } on FormatException catch (x) {
    e
      ..writeln('mcgen: ${x.message}')
      ..write(_usage);
    return 64;
  }

  final root = opts.option('root') != null
      ? p.normalize(p.absolute(workDir, opts.option('root')))
      : findRepoRoot(workDir);
  if (root == null || !Directory(root).existsSync()) {
    e.writeln('mcgen: no root: pass --root, or run inside a git checkout');
    return 64;
  }
  if (command == 'buildgen') {
    try {
      return runBuildgen(
        root,
        check: opts.flag('check'),
        adopt: opts.flag('adopt'),
        only: opts.rest.isEmpty
            ? null
            : [
                for (final d in opts.rest)
                  p.posix.joinAll(
                    p.split(p.relative(p.absolute(workDir, d), from: root)),
                  ),
              ],
        out: o,
        err: e,
      );
    } on StateError catch (x) {
      e.writeln('mcgen buildgen: ${x.message}');
      return 1;
    } on FormatException catch (x) {
      e.writeln('mcgen buildgen: ${x.message}');
      return 1;
    } on FileSystemException catch (x) {
      e.writeln('mcgen buildgen: ${x.message}: ${x.path}');
      return 1;
    }
  }
  try {
    final bricks = command == 'gen' ? opts.option('bricks') : null;
    final session = _Session(
      root,
      toolDir == null
          ? ToolLayout.current(bricksDir: bricks)
          : ToolLayout(toolDir, bricksDir: bricks),
      archetypes ?? registry.archetypes,
      dartExecutable,
    );
    if (command == 'gen' && opts.flag('check') && _analyzeAsked(opts)) {
      throw _UsageError(
        '--analyze cannot go with --check: --check writes nothing, so the '
        "files on disk are the last gen's, not what the spec renders now. "
        'Run `gen` without --check',
      );
    }
    final specs = command == 'wire'
        ? const <String>[]
        : session.resolve(opts.rest, all: opts.flag('all'), cwd: workDir);
    return switch (command) {
      'spec' => session.lint(specs, o, e),
      'gen' when opts.option('out') != null => session.genOut(
        specs,
        opts.option('out')!,
        workDir,
        o,
        e,
      ),
      'wire' => runWire(
        root,
        session.context,
        session.formatter,
        config: WireConfig.load(session.tool.configPath),
        only: opts.rest.isEmpty
            ? null
            : [
                for (final d in opts.rest)
                  p.posix.joinAll(
                    p.split(p.relative(p.absolute(workDir, d), from: root)),
                  ),
              ],
        force: opts.flag('force'),
        refreshOwned: opts.flag('refresh-owned'),
        check: opts.flag('check'),
        out: o,
        err: e,
      ),
      'gen' => session.gen(
        specs,
        check: opts.flag('check'),
        force: opts.flag('force'),
        // On by default when gen writes; `--check` analyses only when asked.
        analyze: opts.flag('analyze') && !opts.flag('check'),
        codegen: opts.flag('codegen'),
        out: o,
        err: e,
      ),
      _ => session.check(specs, o, e),
    };
  } on McgenException catch (x) {
    e.writeln(x);
    return 1;
  } on _UsageError catch (x) {
    e.writeln('mcgen: ${x.message}');
    return 64;
  } on FormatException catch (x) {
    // A malformed mcgen.yaml, schema or brick.yaml (YamlException is one).
    e.writeln('mcgen: ${x is YamlException ? x.toString() : x.message}');
    return 1;
  } on FileSystemException catch (x) {
    e.writeln('mcgen: ${x.message}: ${x.path}');
    return 1;
  } on StateError catch (x) {
    e.writeln('mcgen: ${x.message}');
    return 1;
  }
}

class _UsageError implements Exception {
  _UsageError(this.message);

  final String message;
}

class _Session {
  _Session(this.root, this.tool, this.archetypes, String? dartExecutable)
    : dart = dartExecutable,
      config = tool.loadConfig(),
      schema = SpecSchema.load(tool.schemaPath),
      index = RepoIndex.scan(root) {
    generator = Generator(
      config: config,
      archetypes: archetypes,
      bricks: BrickSet(tool.bricksDir),
      formatter: DartFormatter(config, dartExecutable: dartExecutable),
    );
  }

  final String root;
  final ToolLayout tool;
  final Map<String, Archetype> archetypes;
  final McgenConfig config;
  final SpecSchema schema;
  final RepoIndex index;
  late final Generator generator;
  late final DartFormatter formatter = generator.formatter;

  /// Absolute paths output must never contain: the trees mcgen reads.
  List<String> get forbidden => [root, tool.dir];

  /// Root-relative spec paths for [targets].
  List<String> resolve(
    List<String> targets, {
    required bool all,
    required String cwd,
  }) {
    if (all) {
      if (targets.isNotEmpty) throw _UsageError('--all takes no modules');
      return index.specFiles;
    }
    if (targets.isEmpty) {
      throw _UsageError('name at least one module, or pass --all');
    }
    final out = <String>[];
    for (final t in targets) {
      if (t.contains('/') || t.endsWith('.yaml') || t == '.') {
        var abs = p.normalize(p.absolute(cwd, t));
        if (FileSystemEntity.isDirectorySync(abs)) {
          abs = p.join(abs, 'mcgen.yaml');
        }
        if (!File(abs).existsSync()) throw _UsageError('no spec at $t');
        if (!p.isWithin(root, abs)) throw _UsageError('$t is outside the root');
        out.add(p.posix.joinAll(p.split(p.relative(abs, from: root))));
      } else {
        final hits = [
          for (final s in index.specFiles)
            if (p.posix.basename(p.posix.dirname(s)) == t) s,
        ];
        if (hits.isEmpty) {
          throw _UsageError(
            'no spec for module "$t" under app/, feature/ or utility/',
          );
        }
        if (hits.length > 1) {
          throw _UsageError(
            'module "$t" has several specs: ${hits.join(', ')}',
          );
        }
        out.add(hits.single);
      }
    }
    return out;
  }

  ModuleSpec load(String rel) => loadSpec(
    text: File(p.join(root, rel)).readAsStringSync(),
    file: rel,
    schema: schema,
  );

  final _loaded = <String, ModuleSpec>{};
  final _failed = <String, List<Diagnostic>>{};

  ModuleSpec? _tryLoad(String rel) {
    if (_loaded.containsKey(rel)) return _loaded[rel];
    if (_failed.containsKey(rel)) return null;
    try {
      return _loaded[rel] = load(rel);
    } on McgenException catch (x) {
      _failed[rel] = x.diagnostics;
      return null;
    }
  }

  /// Loads the targeted specs; diagnostics of the ones that fail go to [bad].
  List<ModuleSpec> loadAll(List<String> rels, List<Diagnostic> bad) {
    final specs = [for (final rel in rels) ?_tryLoad(rel)];
    for (final rel in rels) {
      bad.addAll(_failed[rel] ?? const []);
    }
    return specs;
  }

  /// Every spec under the root (and the targets): the context lint and the
  /// package catalog see, whichever modules are named. A broken spec that
  /// is not a target is left out of it; it is reported when targeted.
  List<ModuleSpec> get context {
    for (final rel in index.specFiles) {
      _tryLoad(rel);
    }
    return _loaded.values.toList();
  }

  List<ModuleSpec> others(ModuleSpec s) => [
    for (final x in context)
      if (!identical(x, s)) x,
  ];

  int lint(List<String> rels, StringSink out, StringSink err) {
    final diags = <Diagnostic>[];
    final specs = loadAll(rels, diags);
    final ctx = LintContext(
      index: index,
      config: config,
      archetypes: archetypes,
      specs: context,
    );
    for (final s in specs) {
      diags.addAll(lintSpec(s, ctx));
    }
    diags.sort();
    for (final d in diags) {
      err.writeln(d);
    }
    out.writeln(
      'mcgen spec lint: ${rels.length} spec(s), ${diags.length} error(s)',
    );
    return diags.isEmpty ? 0 : 1;
  }

  List<GeneratedModule> _generateAll(List<String> rels) {
    final diags = <Diagnostic>[];
    final specs = loadAll(rels, diags);
    if (diags.isNotEmpty) throw McgenException(diags..sort());
    final gens = <GeneratedModule>[];
    for (final s in specs) {
      try {
        gens.add(
          generator.generate(
            s,
            index: index,
            specs: others(s),
            forbidden: forbidden,
          ),
        );
      } on McgenException catch (x) {
        diags.addAll(x.diagnostics);
      }
    }
    if (diags.isNotEmpty) throw McgenException(diags..sort());
    return gens;
  }

  final String? dart;

  int gen(
    List<String> rels, {
    required bool check,
    required bool force,
    required bool analyze,
    bool codegen = true,
    required StringSink out,
    required StringSink err,
  }) {
    final gens = _generateAll(rels);
    final plans = [
      for (final g in gens)
        (g, planWrite(g, p.join(root, g.spec.moduleDir), force: force)),
    ];
    final drift = [for (final (_, plan) in plans) ...plan.drift];
    if (drift.isNotEmpty) {
      err.writeln(
        'mcgen gen: refusing to write anything: ${drift.length} drifted file(s)',
      );
      for (final d in drift) {
        err.writeln('  $d');
      }
      err.writeln(
        drift.every((d) => d.kind == DriftKind.roundTrip)
            ? 'remedies: an exemplar must equal its render outside keep regions: fix the spec or the templates, or move hand-written code into a keep region'
            : 'remedies: move the edit into a keep region or the spec, add the file to owned: (mixed modules), or pass --force',
      );
      return 1;
    }
    var dirty = false;
    // Codegen runs for every module of the call that is not ejected, clean
    // or not: a clean module can still lack generated code (an earlier
    // tool/gen.sh failed), and tool/gen.sh is a no-op when it is fresh.
    final codegenDirs = <String>[];
    for (final (g, plan) in plans) {
      final dir = g.spec.moduleDir;
      for (final n in plan.notes) {
        out.writeln('$dir: $n');
      }
      if (plan.ejected) continue;
      codegenDirs.add(dir);
      if (plan.clean) {
        out.writeln(check ? '$dir: up to date' : '$dir: no changes');
        continue;
      }
      dirty = true;
      final verb = check ? 'would ' : '';
      out.writeln(
        check
            ? '$dir: out of date'
            : '$dir: wrote ${plan.changes.length + (plan.manifestChanged ? 1 : 0)} file(s)',
      );
      for (final c in plan.changes) {
        final forced = c.forced == null ? '' : ' (forced over ${c.forced})';
        out.writeln('  $verb${c.kind.name} $dir/${c.path}$forced');
      }
      if (plan.manifestChanged) {
        out.writeln('  ${verb}write $dir/$manifestPath');
      }
      if (!check) applyPlan(plan, p.join(root, dir));
    }
    if (!check && codegen && codegenDirs.isNotEmpty) {
      if (_codegen(codegenDirs, out, err) != 0) return 1;
    }
    if (analyze) {
      final failed = _analyze(gens, plans, out, err);
      if (failed) return 1;
    }
    return check && dirty ? 1 : 0;
  }

  /// ADR-0019: the committed generated code (freezed, json, retrofit,
  /// injectable, gen-l10n, BDD) of the modules of the call, through the repo's
  /// one entry point, `tool/gen.sh`. A root without it (a test's temporary
  /// tree) has nothing to run.
  int _codegen(List<String> dirs, StringSink out, StringSink err) {
    final script = p.join(root, 'tool', 'gen.sh');
    if (!File(script).existsSync()) return 0;
    final r = Process.runSync(script, dirs, workingDirectory: root);
    out.write(r.stdout);
    err.write(r.stderr);
    if (r.exitCode != 0) {
      err.writeln(
        'mcgen gen: tool/gen.sh ${dirs.join(' ')} failed (exit ${r.exitCode}); '
        'fix the spec or the generated sources, or pass --no-codegen',
      );
    }
    return r.exitCode;
  }

  /// P-129: the analyzer over what gen generated (every module that gen
  /// writes: not an exemplar, not an ejected module). True when it found
  /// something. A root that was never resolved (`pub get`) is skipped: there
  /// is nothing to analyse against.
  bool _analyze(
    List<GeneratedModule> gens,
    List<(GeneratedModule, WritePlan)> plans,
    StringSink out,
    StringSink err,
  ) {
    if (!canAnalyze(root)) return false;
    final requests = <AnalyzeRequest>[
      for (final (g, plan) in plans)
        if (!plan.ejected && !g.spec.exemplar)
          AnalyzeRequest(
            module: g.spec.module,
            moduleDir: g.spec.moduleDir,
            archetype: g.spec.archetype,
            specPath: p.posix.join(g.spec.moduleDir, 'mcgen.yaml'),
            reportable: {
              for (final f in g.files.values)
                if (f.ownership == 'managed') f.path,
              for (final c in plan.changes) c.path,
            },
          ),
    ];
    if (requests.isEmpty) return false;
    final stats = AnalyzeStats();
    final List<AnalyzeIssue> issues;
    try {
      issues = analyzeModules(root, requests, dart: dart, stats: stats);
    } on AnalyzeUnavailable catch (x) {
      err.writeln('mcgen gen: ${x.message} (or pass --no-analyze)');
      return true;
    }
    out.writeln(
      'mcgen gen: analysed ${requests.length} module(s) in '
      '${stats.totalSeconds.toStringAsFixed(1)} s (generators '
      '${stats.generatorSeconds.toStringAsFixed(1)} s, analyzer '
      '${stats.analyzerSeconds.toStringAsFixed(1)} s)',
    );
    if (issues.isEmpty) return false;
    err.writeln(
      'mcgen gen: the analyzer found ${issues.length} problem(s) in generated code (the lint gate fails on every severity):',
    );
    final specOf = {for (final r in requests) r.module: r.specPath};
    for (final i in issues) {
      err.writeln('  $i');
    }
    for (final m in {for (final i in issues) i.module}) {
      if (specOf[m] case final spec?) {
        err.writeln(
          '  ${specNote(spec, issues.where((i) => i.module == m))}',
        );
      }
    }
    return true;
  }

  int genOut(
    List<String> rels,
    String outDir,
    String cwd,
    StringSink out,
    StringSink err,
  ) {
    if (rels.length != 1) throw _UsageError('--out renders exactly one module');
    final dir = p.normalize(p.absolute(cwd, outDir));
    final d = Directory(dir);
    if (d.existsSync() && d.listSync().isNotEmpty) {
      throw _UsageError('--out $outDir is not empty');
    }
    final g = _generateAll(rels).single;
    for (final f in g.files.values) {
      File(p.join(dir, f.path))
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(f.content);
    }
    File(p.join(dir, manifestPath))
      ..parent.createSync(recursive: true)
      ..writeAsStringSync(g.manifest.encode());
    out.writeln(
      '${g.spec.moduleDir}: rendered ${g.files.length + 1} file(s) into $outDir',
    );
    return 0;
  }

  int check(List<String> rels, StringSink out, StringSink err) {
    final diags = <Diagnostic>[];
    final specs = loadAll(rels, diags);
    final drift = <Drift>[];
    for (final s in specs) {
      GeneratedModule? g;
      if (s.ownership != Ownership.ejected || s.exemplar) {
        try {
          g = generator.generate(
            s,
            index: index,
            specs: others(s),
            forbidden: forbidden,
          );
        } on McgenException catch (x) {
          diags.addAll(x.diagnostics);
        }
      }
      drift.addAll(checkModule(s, p.join(root, s.moduleDir), g));
    }
    diags.sort();
    drift.sort();
    for (final d in diags) {
      err.writeln(d);
    }
    for (final d in drift) {
      err.writeln(d);
    }
    out.writeln(
      'mcgen check: ${rels.length} module(s), ${drift.length} drift, ${diags.length} error(s)',
    );
    return drift.isEmpty && diags.isEmpty ? 0 : 1;
  }
}

/// Whether `--analyze` was given as such (not the default, not `--no-analyze`).
bool _analyzeAsked(ArgResults opts) =>
    opts.wasParsed('analyze') && opts.flag('analyze');
