// T-0078: the interactive archetype (P2-07). Its only exemplar,
// feature/trivia/trivia_quiz, is its golden: the render must equal it outside
// keep regions and owned files (plan 02 KD1, ADR-0017). It is the only IX
// module, so two throwaway probes with other engines and rules carry the
// generalisation proof (tool/T-0078-AC3_ix_probe.sh runs them under Bazel).

import 'dart:io';

import 'package:mcgen/mcgen.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/support.dart';

const _rel = 'feature/trivia/trivia_quiz';
final String _exemplar = p.join(repoRoot, _rel);

Directory _utilities(String tag) {
  final root = tempRoot(tag);
  for (final d in Directory(p.join(repoRoot, 'utility')).listSync()) {
    final pubspec = File(p.join(d.path, 'pubspec.yaml'));
    if (pubspec.existsSync()) {
      writeFile(
        root,
        'utility/${p.basename(d.path)}/pubspec.yaml',
        pubspec.readAsStringSync(),
      );
    }
  }
  return root;
}

/// A temp root holding a copy of the exemplar, with [edit] applied to its
/// spec.
Directory _copyRoot(String tag, {String Function(String)? edit}) {
  final root = _utilities(tag);
  for (final f in listTree(_exemplar)) {
    final out = File(p.join(root.path, _rel, f));
    out.parent.createSync(recursive: true);
    out.writeAsBytesSync(File(p.join(_exemplar, f)).readAsBytesSync());
  }
  if (edit != null) {
    final spec = File(p.join(root.path, _rel, 'mcgen.yaml'));
    final before = spec.readAsStringSync();
    final after = edit(before);
    expect(after, isNot(before), reason: 'the edit changed the spec');
    spec.writeAsStringSync(after);
  }
  return root;
}

Generator get _generator {
  final tool = ToolLayout(mcgenDir);
  final cfg = tool.loadConfig();
  return Generator(
    config: cfg,
    archetypes: archetypes,
    bricks: BrickSet(tool.bricksDir),
    formatter: DartFormatter(cfg),
  );
}

GeneratedModule _render(String root, String specRel) => _generator.generate(
  loadSpec(
    text: File(p.join(root, specRel)).readAsStringSync(),
    file: specRel,
    schema: schema,
  ),
  index: RepoIndex.scan(root),
  forbidden: [root, mcgenDir],
);

const _probes = ['zz_ix_timed', 'zz_ix_untimed'];

/// A probe's spec alone, in a temp root at feature/zz_probe/<module>.
Directory _probeRoot(
  String module,
  String tag, {
  String Function(String)? edit,
}) {
  final root = _utilities(tag);
  final spec = readFixture('$module/mcgen.yaml');
  writeFile(
    root,
    'feature/zz_probe/$module/mcgen.yaml',
    edit == null ? spec : edit(spec),
  );
  return root;
}

String _probeSpec(String module) => 'feature/zz_probe/$module/mcgen.yaml';

/// [spec] without the key [key] of the options map [section] (and its block
/// scalar's lines).
String _dropKey(String spec, String section, String key) {
  final lines = spec.split('\n');
  final start = lines.indexWhere((l) => l == '  $section:');
  expect(start, greaterThan(-1), reason: 'options.$section exists');
  var i = start + 1;
  while (i < lines.length && lines[i].startsWith('    ')) {
    if (lines[i].startsWith('    $key:')) {
      var end = i + 1;
      while (end < lines.length && lines[end].startsWith('      ')) {
        end++;
      }
      lines.removeRange(i, end);
      return lines.join('\n');
    }
    i++;
  }
  fail('options.$section.$key not found');
}

void main() {
  group('T-0078-AC1 trivia_quiz round-trips', () {
    test('T-0078-AC1 mcgen gen trivia_quiz --check exits 0 against the '
        'exemplar', () {
      final r = mcgen(['gen', '--check', 'trivia_quiz'], cwd: repoRoot);
      expect(r.code, 0, reason: '$r');
      expect(r.out, contains('$_rel: up to date'));
      final c = mcgen(['check', 'trivia_quiz'], cwd: repoRoot);
      expect(c.code, 0, reason: '$c');
    });

    test('T-0078-AC1 the round-trip golden: compareToExemplar finds the '
        'render identical to the real exemplar', () {
      final gen = _render(repoRoot, '$_rel/mcgen.yaml');
      final diff = compareToExemplar(gen, _exemplar);
      expect(diff.identical, isTrue, reason: '$diff');
      for (final f in gen.files.values) {
        if (f.ownership == 'owned') {
          // Step stubs, and the scoring feature (its Examples table is
          // unpadded, which a generated table cannot be).
          expect(
            f.path.startsWith('test/feature/step/') ||
                f.path == 'test/feature/trivia_quiz_scoring.feature',
            isTrue,
            reason: 'unexpected owned file: ${f.path}',
          );
        }
      }
      for (final f in [
        'lib/src/presentation/bloc/trivia_play_bloc.dart',
        'lib/src/presentation/bloc/trivia_play_event.dart',
        'lib/src/presentation/bloc/trivia_play_state.dart',
        'lib/src/presentation/bloc/trivia_results_bloc.dart',
        'lib/src/flow/trivia_quiz_flow.dart',
        'lib/src/navigator/trivia_quiz_navigator.dart',
        'lib/trivia_quiz.dart',
        'pubspec.yaml',
        'test/feature/trivia_quiz_timer.feature',
      ]) {
        expect(gen.files.keys, contains(f));
        expect(gen.files[f]!.ownership, 'managed', reason: f);
      }
      // wire and buildgen own these (ADR-0018): never rendered.
      expect(gen.files.keys, isNot(contains('BUILD.bazel')));
      expect(gen.files.keys, isNot(contains('lib/src/di/flow_scope.dart')));
    });

    test('T-0078-AC1 a changed spec field makes --check exit 1 and name the '
        'file', () {
      final arb = _copyRoot(
        'field-arb',
        edit: (s) => s.replaceFirst('de: Trivia,', 'de: Quiz,'),
      );
      final view = _copyRoot(
        'field-view',
        edit: (s) => s.replaceFirst('doc: From 1.', 'doc: From one.'),
      );
      addTearDown(() {
        arb.deleteSync(recursive: true);
        view.deleteSync(recursive: true);
      });
      final a = mcgen(['gen', '--check', '--root', arb.path, 'trivia_quiz']);
      expect(a.code, 1, reason: '$a');
      expect(
        a.err,
        contains('$_rel/lib/src/l10n/trivia_quiz_de.arb: round-trip'),
      );
      final v = mcgen(['gen', '--check', '--root', view.path, 'trivia_quiz']);
      expect(v.code, 1, reason: '$v');
      expect(
        v.err,
        contains(
          '$_rel/lib/src/presentation/bloc/trivia_play_state.dart: round-trip',
        ),
      );
      expect(
        RegExp('round-trip').allMatches(v.err),
        hasLength(1),
        reason: v.err,
      );
    });

    test('T-0078-AC1 an edit inside the keep region keeps --check green; an '
        'edit outside one fails it', () {
      final root = _copyRoot('keep');
      addTearDown(() => root.deleteSync(recursive: true));
      final bloc = File(
        p.join(
          root.path,
          _rel,
          'lib/src/presentation/bloc/trivia_results_bloc.dart',
        ),
      );
      final original = bloc.readAsStringSync();
      const call = '        _navigator.openComic(id);\n';
      expect(original, contains(call));
      bloc.writeAsStringSync(
        original.replaceFirst(
          call,
          '        // A hand-written handler.\n$call',
        ),
      );
      final inside = mcgen([
        'gen',
        '--check',
        '--root',
        root.path,
        'trivia_quiz',
      ]);
      expect(inside.code, 0, reason: '$inside');
      bloc.writeAsStringSync(
        original.replaceFirst(
          'bool _started = false;',
          'bool _started = true;',
        ),
      );
      final outside = mcgen([
        'gen',
        '--check',
        '--root',
        root.path,
        'trivia_quiz',
      ]);
      expect(outside.code, 1, reason: '$outside');
      expect(outside.err, contains('trivia_results_bloc.dart: round-trip'));
    });

    test('T-0078-AC1 gen writes only the manifest into an exemplar, and the '
        'committed manifest is the one it writes', () {
      final root = _copyRoot('manifest');
      addTearDown(() => root.deleteSync(recursive: true));
      final dir = p.join(root.path, _rel);
      final before = hashTree(dir);
      final committed = File(p.join(dir, '.mcgen/manifest.json'))
          .readAsStringSync();
      File(p.join(dir, '.mcgen/manifest.json')).deleteSync();
      final r = mcgen(['gen', '--root', root.path, 'trivia_quiz']);
      expect(r.code, 0, reason: '$r');
      expect(r.out, contains('write $_rel/.mcgen/manifest.json'));
      expect(hashTree(dir), before, reason: 'only the manifest, unchanged');
      final manifest = Manifest.decode(committed);
      expect(manifest.ownership, 'ejected');
      expect(
        manifest
            .files['lib/src/presentation/bloc/trivia_results_bloc.dart']!
            .keep
            .keys,
        ['results.open'],
      );
    });
  });

  group('T-0078-AC2 the exemplar stays what it was', () {
    test('T-0078-AC2 the only keep region is the results open handler, and '
        'the engine, the pages and the env are owned, not rendered', () {
      final gen = _render(repoRoot, '$_rel/mcgen.yaml');
      final keeps = {
        for (final f in gen.files.values)
          for (final k in gen.manifest.files[f.path]!.keep.keys) k,
      };
      expect(keeps, {'results.open'});
      for (final own in [
        'lib/src/domain/engine/trivia_engine.dart',
        'lib/src/domain/engine/scoring.dart',
        'lib/src/presentation/page/trivia_play_page.dart',
        'lib/src/presentation/bloc/trivia_setup_bloc.dart',
        'lib/src/flow/trivia_quiz_flow_state.dart',
        'test/feature/util/trivia_quiz_env.dart',
        'test/architecture/architecture_test.dart',
      ]) {
        expect(gen.files.keys, isNot(contains(own)), reason: own);
      }
    });
  });

  group('T-0078-AC3 two probes with other engines', () {
    for (final module in _probes) {
      test('T-0078-AC3 $module lints clean and renders the same bytes in two '
          'roots', () {
        final a = _probeRoot(module, 'a-$module');
        final b = _probeRoot(module, 'b-$module');
        addTearDown(() {
          a.deleteSync(recursive: true);
          b.deleteSync(recursive: true);
        });
        final lint = mcgen(['spec', 'lint', '--root', a.path, module]);
        expect(lint.code, 0, reason: '$lint');
        final ga = _render(a.path, _probeSpec(module));
        final gb = _render(b.path, _probeSpec(module));
        expect(
          {for (final f in ga.files.values) f.path: f.content},
          {for (final f in gb.files.values) f.path: f.content},
        );
      });
    }

    test('T-0078-AC3 the timed probe has a ticker, pauses and a countdown '
        'clock; the untimed one has none of them', () {
      final timed = _probeRoot('zz_ix_timed', 'timed');
      final untimed = _probeRoot('zz_ix_untimed', 'untimed');
      addTearDown(() {
        timed.deleteSync(recursive: true);
        untimed.deleteSync(recursive: true);
      });
      final t = _render(timed.path, _probeSpec('zz_ix_timed'));
      final u = _render(untimed.path, _probeSpec('zz_ix_untimed'));
      String of(GeneratedModule g, String path) => g.files[path]!.content;
      const bloc = 'lib/src/presentation/bloc/trivia_play_bloc.dart';
      const event = 'lib/src/presentation/bloc/trivia_play_event.dart';
      const flow = 'lib/src/flow/%s_flow.dart';
      final tb = of(t, bloc);
      expect(tb, contains('enum _Pause {'));
      expect(tb, contains('RuleEngine(round)'));
      expect(tb, contains('_ticker.every(TriviaTicker.frame'));
      expect(tb, contains('_clock.pause();'));
      expect(of(t, event), contains('TriviaPlayEvent.foreground'));
      expect(
        of(t, flow.replaceFirst('%s', 'zz_ix_timed')),
        contains('required this.clock'),
      );
      final ub = of(u, bloc);
      for (final gone in [
        '_Pause',
        '_ticker',
        '_clock',
        '_frame',
        '_due',
        'Ticker',
      ]) {
        expect(ub, isNot(contains(gone)), reason: gone);
      }
      expect(ub, isNot(contains('Future<void> close()')));
      expect(ub, contains('StepEngine(round)'));
      expect(ub, contains('engine.answer(choiceId)'));
      expect(of(u, event), isNot(contains('foreground')));
      expect(
        of(u, flow.replaceFirst('%s', 'zz_ix_untimed')),
        isNot(contains('clock')),
      );
      // Neither has the hint nor reads the flags; both name their own engine.
      for (final g in [t, u]) {
        expect(of(g, bloc), isNot(contains('_flags')));
        expect(of(g, bloc), isNot(contains('TriviaEngine')));
        expect(
          g.files.keys,
          isNot(contains('lib/src/flags/zz_ix_timed_flags.dart')),
        );
        expect(of(g, 'pubspec.yaml'), isNot(contains('mc_feature_flags')));
      }
    });

    test('T-0078-AC3 each probe has a Scenario Outline driven by its rule\'s '
        'examples, with rows that differ between the engines', () {
      final rows = <String, String>{};
      for (final module in _probes) {
        final root = _probeRoot(module, 'outline-$module');
        addTearDown(() => root.deleteSync(recursive: true));
        final g = _render(root.path, _probeSpec(module));
        final feature = g.files['test/feature/$module.feature']!.content;
        expect(feature, contains('Scenario Outline:'));
        expect(feature, contains('Examples:'));
        rows[module] = feature;
      }
      expect(rows['zz_ix_timed'], contains("'C20000 W0x9'"));
      expect(rows['zz_ix_timed'], contains('| 0 '));
      expect(rows['zz_ix_untimed'], contains("'C0x10'"));
    });

    test(
      'T-0078-AC3 gen emits no BUILD.bazel and no flow_scope.dart (ADR-0018)',
      () {
        final root = _probeRoot('zz_ix_timed', 'no-build');
        addTearDown(() => root.deleteSync(recursive: true));
        final g = _render(root.path, _probeSpec('zz_ix_timed'));
        expect(g.files.keys, isNot(contains('BUILD.bazel')));
        expect(g.files.keys, isNot(contains('lib/src/di/flow_scope.dart')));
        // The pubspec carries the root-import packages instead.
        final pubspec = g.files['pubspec.yaml']!.content;
        for (final dep in ['dio', 'mc_di', 'mc_monitoring', 'mc_session']) {
          expect(pubspec, contains('  $dep:'), reason: dep);
        }
      },
    );

    test('T-0078-AC3 a step no template knows is written once, as a failing '
        'owned stub', () {
      final root = _probeRoot(
        'zz_ix_untimed',
        'stub',
        edit: (s) => s.replaceFirst(
          "          - \"And I play the answers {'C0 W0x9'}\"\n",
          "          - \"And I play the answers {'C0 W0x9'}\"\n"
              "          - And the shelf holds {3} boxes of {'tea'}\n",
        ),
      );
      addTearDown(() => root.deleteSync(recursive: true));
      final g = _render(root.path, _probeSpec('zz_ix_untimed'));
      final stub = g.files['test/feature/step/the_shelf_holds_boxes_of.dart']!;
      expect(stub.ownership, 'owned');
      expect(
        stub.content,
        contains("fail('step \"theShelfHoldsBoxesOf\" is not written yet');"),
      );
    });

    test('T-0078-AC3 a navigator method with several arguments gets distinct '
        'parameter names', () {
      final root = _probeRoot(
        'zz_ix_timed',
        'params',
        edit: (s) => s.replaceFirst(
          'outbound: [openComic(ComicId),',
          'outbound: [openComic(ComicId), "openBoth(ComicId, ComicId)",',
        ),
      );
      addTearDown(() => root.deleteSync(recursive: true));
      final g = _render(root.path, _probeSpec('zz_ix_timed'));
      expect(
        g.files['lib/src/navigator/zz_ix_timed_navigator.dart']!.content,
        contains('openBoth(ComicId id, ComicId id2)'),
      );
    });

    test('T-0078-AC3 a <<word>> in a prose slot or a snippet is text, not a '
        'template variable', () {
      final root = _probeRoot(
        'zz_ix_timed',
        'tplword',
        edit: (s) =>
            '$s  prose:\n    play.state.playing: Step <<Bloc>> and <<nothing>>.\n',
      );
      addTearDown(() => root.deleteSync(recursive: true));
      final g = _render(root.path, _probeSpec('zz_ix_timed'));
      expect(
        g.files['lib/src/presentation/bloc/trivia_play_state.dart']!.content,
        contains('/// Step <<Bloc>> and <<nothing>>.'),
      );
    });

    test('T-0078-AC3 a prose slot no template uses fails gen, naming it', () {
      final root = _probeRoot(
        'zz_ix_timed',
        'prose',
        edit: (s) => '$s  prose:\n    flow.dco: A typo.\n',
      );
      addTearDown(() => root.deleteSync(recursive: true));
      final r = mcgen(['gen', '--check', '--root', root.path, 'zz_ix_timed']);
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        contains('options.prose has slot(s) no template uses: flow.dco'),
      );
    });
  });

  group('T-0078-AC3 lint rejects a spec that misses a role', () {
    List<String> lintWith(String module, String Function(String) edit) {
      final root = _probeRoot(module, 'lint', edit: edit);
      addTearDown(() => root.deleteSync(recursive: true));
      final r = mcgen(['spec', 'lint', '--root', root.path, module]);
      expect(r.code, 1, reason: '$r');
      final g = mcgen(['gen', '--check', '--root', root.path, module]);
      expect(g.err, isNot(contains('Instance of')), reason: g.err);
      return [
        for (final l in r.err.trim().split('\n'))
          l.substring(l.indexOf('error')),
      ];
    }

    const timedRoles = <String, List<String>>{
      'files': ['engine', 'models', 'seeds', 'analytics', 'ticker'],
      'names': [
        'engine',
        'phase',
        'seeds',
        'request',
        'finished',
        'answered',
        'setup_page',
        'play_page',
        'results_page',
        'setup_screen',
        'play_screen',
        'results_screen',
        'ticker',
        'clock',
      ],
      'play': [
        'fetch',
        'fetch_args',
        'finished',
        'answer',
        'view_setup',
        'on_started',
        'on_answered',
        'on_finished',
      ],
      'results': ['submit', 'play_again', 'server_type', 'open', 'round_id'],
    };
    for (final MapEntry(key: section, value: roles) in timedRoles.entries) {
      for (final role in roles) {
        test('T-0078-AC3 options.$section.$role is required', () {
          final errors = lintWith(
            'zz_ix_timed',
            (s) => _dropKey(s, section, role),
          );
          // The open method also names the id type of the results page.
          expect(
            errors,
            contains(
              'error [interactive] options.$section.$role: options.$section needs "$role"',
            ),
          );
        });
      }
    }

    test('T-0078-AC3 the untimed probe needs no ticker or clock, and rejects '
        'them', () {
      final errors = lintWith(
        'zz_ix_untimed',
        (s) => s.replaceFirst(
          '    engine: StepEngine\n',
          '    engine: StepEngine\n    ticker: TriviaTicker\n',
        ),
      );
      expect(errors, [
        'error [interactive] options.names.ticker: unknown key "ticker" for an untimed round',
      ]);
    });

    test('T-0078-AC3 lint names the other mistakes a spec can make', () {
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst('options:\n', 'options:\n  colour: red\n'),
        ),
        ['error [interactive] options.colour: unknown key "colour"'],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst('prefix: Trivia', 'prefix: trivia'),
        ),
        [
          'error [interactive] options.prefix: "trivia" is not a PascalCase prefix',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst('engine: RuleEngine', 'engine: "Rule Engine"'),
        ),
        [
          'error [interactive] options.names.engine: "Rule Engine" is not a Dart identifier',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            'engine: domain/engine/trivia_engine.dart',
            'engine: Engine.dart',
          ),
        ),
        [
          'error [interactive] options.files.engine: "Engine.dart" is not a path under lib/src/ ending in .dart',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst('open: openComic', 'open: openSeries'),
        ),
        [
          'error [interactive] options.results.open: the navigator has no method "openSeries"',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(', requestSignIn() -> Future<bool>', ''),
        ),
        [
          'error [interactive] navigator: an interactive navigator needs requestSignIn() -> Future<bool> (plan 01 section 6.1)',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            'outbound: [openComic(ComicId)',
            'outbound: [openComic(ComicId), openSeries(SeriesId)',
          ),
        ),
        [
          'error [interactive] options.ids: the navigator takes "SeriesId", which options.ids lacks',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            '  request:\n    - {name: category, type: String}\n    - {name: difficulty, type: String}\n',
            '  request: []\n',
          ),
        ),
        [
          'error [interactive] options.request: options.request needs at least one field',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst('name: remainingMs', 'name: left'),
        ),
        [
          'error [interactive] options.view: a timed round needs the view field "remainingMs"',
        ],
      );
      expect(
        lintWith(
          'zz_ix_untimed',
          (s) => s.replaceFirst('name: confirmingQuit', 'name: quitting'),
        ),
        [
          'error [interactive] options.view: options.view needs the field "confirmingQuit"',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            '    fetch: fetchRound\n',
            '    fetch: fetchRound\n    colour: red\n',
          ),
        ),
        ['error [interactive] options.play.colour: unknown key "colour"'],
      );
    });

    test('T-0078-AC3 requestSignIn takes no argument and answers a '
        'Future<bool>', () {
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            'requestSignIn() -> Future<bool>',
            'requestSignIn(ComicId) -> Future<bool>',
          ),
        ),
        [
          'error [interactive] navigator: an interactive navigator needs requestSignIn() -> Future<bool> (plan 01 section 6.1)',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            'requestSignIn() -> Future<bool>',
            'requestSignIn()',
          ),
        ),
        [
          'error [interactive] navigator: an interactive navigator needs requestSignIn() -> Future<bool> (plan 01 section 6.1)',
        ],
      );
    });

    test('T-0078-AC3 the open method cannot be named like a results event, '
        'and a request field cannot be named like a flow member', () {
      expect(
        lintWith('zz_ix_timed', (s) => s.replaceAll('openComic', 'start')),
        [
          'error [interactive] options.results.open: "start" is the name of a results event; name the navigator method otherwise',
        ],
      );
      for (final name in [
        'navigator',
        'clock',
        'nextSeed',
        'seed',
        'key',
        'linked',
      ]) {
        expect(
          lintWith(
            'zz_ix_timed',
            (s) => s.replaceFirst(
              '{name: category, type: String}',
              '{name: $name, type: String}',
            ),
          ),
          [
            'error [interactive] options.request[0].name: "$name" is a member of the flow; name the request field otherwise',
          ],
          reason: name,
        );
      }
    });

    test('T-0078-AC3 a type that is not a Dart type is a lint error', () {
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            'type: "int", from: "engine.total"',
            'type: "int; x", from: "engine.total"',
          ),
        ),
        [
          'error [interactive] options.view[2].type: "int; x" is not a Dart type',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            '{name: category, type: String}',
            '{name: category, type: "String x"}',
          ),
        ),
        [
          'error [interactive] options.request[0].type: "String x" is not a Dart type',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            'server_type: ServerResult',
            'server_type: Server Result',
          ),
        ),
        [
          'error [interactive] options.results.server_type: "Server Result" is not a Dart type',
        ],
      );
      expect(
        lintWith(
          'zz_ix_timed',
          (s) => s.replaceFirst(
            '    - name: ComicId\n      type: int\n',
            '    - name: ComicId\n      type: "int x"\n',
          ),
        ),
        ['error [interactive] options.ids[0].type: "int x" is not a Dart type'],
      );
    });

    test('T-0078-AC3 a hint needs both its keys and the flags file', () {
      final errors = lintWith(
        'zz_ix_timed',
        (s) => s.replaceFirst(
          '    fetch: fetchRound\n',
          '    fetch: fetchRound\n    hint_offered: "_flags.on"\n',
        ),
      );
      expect(errors, [
        'error [interactive] options.files.flags: options.files needs "flags"',
        'error [interactive] options.play.hint_flags_type: options.play needs "hint_flags_type"',
      ]);
    });

    test('T-0078-AC3 a missing de string is a lint error, not pseudo text', () {
      final errors = lintWith(
        'zz_ix_untimed',
        (s) => s.replaceFirst('de: Trivia,', 'dx: Trivia,'),
      );
      expect(
        errors.any((e) => e.contains('has no "de" text')),
        isTrue,
        reason: '$errors',
      );
    });
  });

  group('T-0078-AC4 the shared pieces', () {
    test('T-0078-AC4 every other exemplar still round-trips', () {
      final r = mcgen(['check', '--all'], cwd: repoRoot);
      expect(r.code, 0, reason: '$r');
    });
  });
}
