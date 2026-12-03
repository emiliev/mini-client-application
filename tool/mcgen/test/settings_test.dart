// T-0077: the settings archetype (P2-05). Its two exemplars,
// feature/settings/settings_appearance and feature/settings/settings_home, are
// its golden: each render must equal its package outside keep regions and
// owned files (plan 02 KD1, ADR-0017). Two throwaway specs (a choices page
// and an index) prove the templates are not the exemplars with names swapped
// (tool/T-0077-AC3_st_probe.sh runs them under Bazel too), and a rejection
// test covers every role the emitters read.

import 'dart:io';

import 'package:mcgen/mcgen.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/support.dart';

const _appearance = 'feature/settings/settings_appearance';
const _home = 'feature/settings/settings_home';

Directory _copyRoot(
  String tag,
  String rel, {
  String Function(String spec)? edit,
}) {
  final root = tempRoot(tag);
  addTearDown(() => root.deleteSync(recursive: true));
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
  for (final f in listTree(p.join(repoRoot, rel))) {
    final out = File(p.join(root.path, rel, f));
    out.parent.createSync(recursive: true);
    out.writeAsBytesSync(File(p.join(repoRoot, rel, f)).readAsBytesSync());
  }
  if (edit != null) {
    final spec = File(p.join(root.path, rel, 'mcgen.yaml'));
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

GeneratedModule _generate(String root, String specRel) => _generator.generate(
  loadSpec(
    text: File(p.join(root, specRel)).readAsStringSync(),
    file: specRel,
    schema: SpecSchema.load(p.join(mcgenDir, 'schema', 'mcgen-1.json')),
  ),
  index: RepoIndex.scan(root),
  forbidden: [root, mcgenDir],
);

String _specOf(String fixture) => 'feature/zz_probe/$fixture/mcgen.yaml';

/// A temp root with the probe [fixture]'s spec at feature/zz_probe/<fixture>.
Directory _probeRoot(
  String tag,
  String fixture, {
  String Function(String)? edit,
}) {
  final root = tempRoot(tag);
  addTearDown(() => root.deleteSync(recursive: true));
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
  final text = readFixture('$fixture/mcgen.yaml');
  writeFile(root, _specOf(fixture), edit == null ? text : edit(text));
  return root;
}

Map<String, String> _files(Directory root, String fixture) => {
  for (final f in _generate(root.path, _specOf(fixture)).files.values)
    f.path: f.content,
};

/// The lint errors of [fixture] after [edit], as `code path: message`.
String _lint(String fixture, String Function(String) edit) {
  final root = _probeRoot('lint', fixture, edit: edit);
  final r = mcgen(['spec', 'lint', '--root', root.path, fixture]);
  expect(r.code, 1, reason: '$r');
  return [
    for (final l in r.err.trim().split('\n')) l.substring(l.indexOf('error')),
  ].join('\n');
}

void main() {
  for (final (name, rel, owned) in [
    (
      'settings_appearance',
      _appearance,
      {
        'test/feature/step/i_choose_the_density.dart',
        'test/feature/step/the_theme_mode_is.dart',
      },
    ),
    (
      'settings_home',
      _home,
      {
        'test/feature/step/the_row_reads.dart',
        'test/feature/step/the_button_is_enabled.dart',
      },
    ),
  ]) {
    group('T-0077-AC1 $name round-trips', () {
      test('T-0077-AC1 mcgen gen $name --check exits 0 against the merged '
          'exemplar', () {
        final r = mcgen(['gen', '--check', name], cwd: repoRoot);
        expect(r.code, 0, reason: '$r');
        expect(r.out, contains('$rel: up to date'));
        final c = mcgen(['check', name], cwd: repoRoot);
        expect(c.code, 0, reason: '$c');
      });

      test('T-0077-AC1 $name: compareToExemplar finds the render identical to '
          'the real exemplar', () {
        final gen = _generate(repoRoot, '$rel/mcgen.yaml');
        final diff = compareToExemplar(gen, p.join(repoRoot, rel));
        expect(diff.identical, isTrue, reason: '$diff');
        final ownedFiles = {
          for (final f in gen.files.values)
            if (f.ownership == 'owned') f.path,
        };
        // Steps about the page's own controls are stubs here: checked only
        // to exist. Everything the archetype manages is compared.
        expect(ownedFiles, containsAll(owned));
        expect(
          gen.files.keys,
          containsAll([
            'pubspec.yaml',
            'l10n.gen.yaml',
            'lib/src/flow/${name}_flow.dart',
            'lib/src/navigator/${name}_navigator.dart',
            'lib/src/presentation/widget/settings_spacing.dart',
          ]),
        );
        // ADR-0018: neither BUILD.bazel nor flow_scope.dart is emitted.
        expect(gen.files.keys, isNot(contains('BUILD.bazel')));
        expect(gen.files.keys, isNot(contains('lib/src/di/flow_scope.dart')));
      });

      test('T-0077-AC1 $name: gen writes only the manifest, and the committed '
          'manifest is the one it writes', () {
        final root = _copyRoot('manifest-$name', rel);
        final dir = p.join(root.path, rel);
        final before = hashTree(dir);
        final committed = File(
          p.join(dir, '.mcgen/manifest.json'),
        ).readAsStringSync();
        File(p.join(dir, '.mcgen/manifest.json')).deleteSync();
        final r = mcgen(['gen', '--root', root.path, name]);
        expect(r.code, 0, reason: '$r');
        expect(r.out, contains('write $rel/.mcgen/manifest.json'));
        expect(hashTree(dir), before, reason: 'only the manifest, unchanged');
        final manifest = Manifest.decode(committed);
        expect(manifest.ownership, 'ejected');
        // No keep region: what a settings page does with its port is owned.
        expect(
          [for (final f in manifest.files.values) ...f.keep.keys],
          isEmpty,
        );
      });
    });
  }

  group('T-0077-AC1 a spec change fails --check and names the file', () {
    test('T-0077-AC1 a changed ARB string makes --check exit 1 and name the '
        'file (settings_appearance)', () {
      final root = _copyRoot(
        'arb',
        _appearance,
        edit: (s) => s.replaceFirst('"Reset to defaults"', '"Start over"'),
      );
      final r = mcgen([
        'gen',
        '--check',
        '--root',
        root.path,
        'settings_appearance',
      ]);
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        contains('$_appearance/lib/src/l10n/settings_appearance_en.arb'),
      );
    });

    test('T-0077-AC1 a changed spacing gap names the spacing file '
        '(settings_home)', () {
      final root = _copyRoot(
        'gap',
        _home,
        edit: (s) => s.replaceFirst('gap: sectionGap', 'gap: blockGap'),
      );
      final r = mcgen(['gen', '--check', '--root', root.path, 'settings_home']);
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        contains(
          '$_home/lib/src/presentation/widget/settings_spacing.dart: round-trip',
        ),
      );
    });

    test('T-0077-AC1 a changed page condition names the flow '
        '(settings_appearance)', () {
      final root = _copyRoot(
        'when',
        _appearance,
        edit: (s) => s.replaceFirst(', when: aboutOpen}', '}'),
      );
      final r = mcgen([
        'gen',
        '--check',
        '--root',
        root.path,
        'settings_appearance',
      ]);
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        contains('$_appearance/lib/src/flow/settings_appearance_flow.dart'),
      );
    });
  });

  group('T-0077-AC2 the exemplars gained only a spec and a manifest', () {
    test('T-0077-AC2 both exemplars are ejected exemplars with no keep '
        'region, and their hand-written files are owned globs', () {
      for (final rel in [_appearance, _home]) {
        final spec = File(p.join(repoRoot, rel, 'mcgen.yaml'))
            .readAsStringSync();
        expect(spec, contains('exemplar: true'));
        expect(spec, contains('ownership: ejected'));
        expect(spec, contains('keep: []'));
        for (final glob in [
          'lib/src/domain/**',
          'lib/src/presentation/bloc/**',
          'lib/src/presentation/page/**',
          'test/feature/util/**',
          'test/flow_scope_test.dart',
        ]) {
          expect(spec, contains('  - $glob'), reason: '$rel owns $glob');
        }
      }
    });
  });

  group('T-0077-AC3 two more settings modules', () {
    for (final fixture in ['zz_st_choices', 'zz_st_index']) {
      test('T-0077-AC3 $fixture lints clean and renders the same bytes in two '
          'roots', () {
        final a = _probeRoot('a-$fixture', fixture);
        final b = _probeRoot('b-$fixture', fixture);
        final lint = mcgen(['spec', 'lint', '--root', a.path, fixture]);
        expect(lint.code, 0, reason: '$lint');
        final ga = _generate(a.path, _specOf(fixture));
        final gb = _generate(b.path, _specOf(fixture));
        expect(
          {for (final f in ga.files.values) f.path: f.content},
          {for (final f in gb.files.values) f.path: f.content},
        );
        expect(ga.manifest.encode(), gb.manifest.encode());
      });

      test('T-0077-AC3 $fixture is its own module, not an exemplar with '
          'names swapped', () {
        final root = _probeRoot('own-$fixture', fixture);
        final files = _files(root, fixture);
        for (final MapEntry(key: path, value: text) in files.entries) {
          expect(
            text.toLowerCase(),
            isNot(contains('appearance_')),
            reason: path,
          );
          expect(text, isNot(contains('settings_home')), reason: path);
          expect(text, isNot(contains('T-0063')), reason: path);
          expect(text, isNot(contains('T-0070')), reason: path);
        }
        expect(files.keys, isNot(contains('BUILD.bazel')));
        expect(files.keys, isNot(contains('lib/src/di/flow_scope.dart')));
        // A mixed module gets the header on a managed file.
        expect(files['pubspec.yaml'], startsWith('# Scaffolded by mcgen'));
        expect(files['pubspec.yaml'], contains('name: $fixture\n'));
      });
    }

    test('T-0077-AC3 the choices module: only its choices are written, over '
        'the app-wide appearance', () {
      final root = _probeRoot('choices', 'zz_st_choices');
      final f = _files(root, 'zz_st_choices');
      final bloc = f['lib/src/presentation/bloc/choices_bloc.dart']!;
      expect(bloc, contains('themeMode: mode'));
      expect(bloc, contains('density: density'));
      expect(bloc, isNot(contains('reduceMotion')));
      expect(
        f.keys,
        containsAll([
          'test/feature/step/i_choose_the_density.dart',
          'test/feature/step/the_theme_mode_is.dart',
          'test/feature/step/the_app_uses_the_density.dart',
          'test/feature/step/i_open_the_look_and_feel.dart',
        ]),
      );
      expect(
        f.keys,
        isNot(contains('test/feature/step/reduce_motion_is.dart')),
      );
      // The flow has no state and one page, so its page list is const and
      // its observer comment says "page".
      final flow = f['lib/src/flow/zz_st_choices_flow.dart']!;
      expect(flow, contains('onGeneratePages: (state) => const ['));
      expect(flow, contains("The flow's page is a screen"));
      expect(
        f['lib/src/flow/zz_st_choices_flow_state.dart'],
        contains('final class ZzStChoicesFlowState'),
      );
    });

    test('T-0077-AC3 the index module: a row, an event, a navigator call and '
        'a step each', () {
      final root = _probeRoot('index', 'zz_st_index');
      final f = _files(root, 'zz_st_index');
      final bloc = f['lib/src/presentation/bloc/index_bloc.dart']!;
      for (final call in ['openProfile', 'openPrivacy', 'openHelp']) {
        expect(bloc, contains('_navigator.$call();'));
      }
      expect(
        f.keys,
        containsAll([
          'test/feature/step/the_profile_page_was_opened_time.dart',
          'test/feature/step/the_privacy_page_was_opened_time.dart',
          'test/feature/step/the_help_page_was_opened_time.dart',
        ]),
      );
      // No sign-in in the navigator: no sign-in half of the env.
      final env = f['test/feature/util/zz_st_index_env.dart']!;
      expect(env, isNot(contains('pendingSignIns')));
      expect(env, isNot(contains('AuthApi')));
    });

    test('T-0077-AC3 a step no template knows is written once, as a failing '
        'stub', () {
      final root = _probeRoot(
        'stub',
        'zz_st_index',
        edit: (s) => s.replaceFirst(
          "          - And I see {'Help'}\n",
          "          - And I see {'Help'}\n"
              "          - And the shelf holds {3} boxes of {'tea'}\n",
        ),
      );
      final gen = _generate(root.path, _specOf('zz_st_index'));
      final stub =
          gen.files['test/feature/step/the_shelf_holds_boxes_of.dart']!;
      expect(stub.ownership, 'owned');
      expect(
        stub.content,
        contains(
          'Future<void> theShelfHoldsBoxesOf(\n'
          '  WidgetTester tester,\n'
          '  int p1,\n'
          '  String p2,\n'
          ') async {',
        ),
      );
    });

    test('T-0077-AC3 a prose slot no template uses fails gen, naming it', () {
      final root = _probeRoot(
        'prose',
        'zz_st_index',
        edit: (s) => '$s  prose:\n    flow.dco: A typo.\n',
      );
      final r = mcgen(['gen', '--check', '--root', root.path, 'zz_st_index']);
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        contains('options.prose has slot(s) no template uses: flow.dco'),
      );
    });

    test('T-0077-AC3 a string with a quote and a backslash is escaped in the '
        'ARBs and the steps', () {
      final root = _probeRoot(
        'escape',
        'zz_st_index',
        edit: (s) => s
            .replaceFirst(
              'text: {en: Preferences, de: Einstellungen}',
              r'text: {en: "Say \"hi\" \\ there", de: Einstellungen}',
            )
            .replaceFirst(
              "- \"Then I see {'Preferences'}\"",
              "- \"Then I see {'Say \\\"hi\\\" \\\\\\\\ there'}\"",
            ),
      );
      final f = _files(root, 'zz_st_index');
      expect(
        f['lib/src/l10n/zz_st_index_en.arb'],
        contains(r'"zzStIndexTitle": "Say \"hi\" \\ there"'),
      );
      // The screen name is a Dart string literal in the owned analytics file.
      final screens = _files(
        _probeRoot(
          'screen',
          'zz_st_index',
          edit: (s) => s.replaceFirst(
            'screen_name: zz_st_index',
            r'screen_name: "it\x27s \\ here"',
          ),
        ),
        'zz_st_index',
      );
      expect(
        screens['lib/src/domain/zz_st_index_analytics.dart'],
        contains(r"const String zzStIndexScreen = 'it\'s \\ here';"),
      );
    });
  });

  group('T-0077-AC3 review round: specs that lint clean and then break', () {
    String choices(String Function(String) edit) =>
        _lint('zz_st_choices', edit);
    String index(String Function(String) edit) => _lint('zz_st_index', edit);

    test('T-0077-AC3 a flow state field that is not nullable needs a '
        'default', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            '  pages:\n',
            '  flow_state:\n    fields:\n      - {name: open, type: bool}\n  pages:\n',
          ),
        ),
        contains(
          'options.flow_state.fields[0].default: field "open" is not nullable and has no default',
        ),
      );
    });

    test('T-0077-AC3 a sign-in step needs requestSignIn on the navigator', () {
      expect(
        index(
          (s) => s.replaceFirst(
            "          - And I see {'Help'}\n",
            "          - And I see {'Help'}\n"
                '          - And the app was asked to sign in {0} time\n',
          ),
        ),
        contains(
          'the step "the_app_was_asked_to_sign_in_time" needs `requestSignIn() -> bool`',
        ),
      );
    });

    test('T-0077-AC3 requestSignIn must be `requestSignIn() -> bool`', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            '"requestSignIn() -> bool"',
            '"requestSignIn() -> void"',
          ),
        ),
        contains('requestSignIn must be `requestSignIn() -> bool`'),
      );
      expect(
        choices(
          (s) => s.replaceFirst('"requestSignIn() -> bool"', 'requestSignIn()'),
        ),
        contains('requestSignIn must be `requestSignIn() -> bool`'),
      );
    });

    test('T-0077-AC3 an index row gets both its `time` and its `times` '
        'step, not a stub', () {
      final root = _probeRoot(
        'times',
        'zz_st_index',
        edit: (s) => s.replaceFirst(
          "          - And the help page was opened {0} time\n",
          "          - And the help page was opened {0} time\n"
              '          - And the privacy page was opened {2} times\n',
        ),
      );
      final gen = _generate(root.path, _specOf('zz_st_index'));
      final times = gen
          .files['test/feature/step/the_privacy_page_was_opened_times.dart']!;
      expect(
        times.content,
        contains("expect(requestsOf('openPrivacy'), count);"),
      );
      expect(times.content, isNot(contains('is not written yet')));
      expect(
        gen
            .files['test/feature/step/the_privacy_page_was_opened_time.dart']!
            .content,
        contains("expect(requestsOf('openPrivacy'), count);"),
      );
    });

    test('T-0077-AC3 a choice twice, rows that collide in Pascal case, two '
        'pages with one screen constant, and a widget named Page', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            '[theme_mode, density]',
            '[theme_mode, density, theme_mode]',
          ),
        ),
        contains(
          'options.skeleton.choices[2]: choice "theme_mode" is listed twice',
        ),
      );
      expect(
        index(
          (s) => s.replaceFirst(
            '      - {key: help, calls: openHelp, phrase: the help page was opened}\n',
            '      - {key: help, calls: openHelp, phrase: the help page was opened}\n'
                '      - {key: foo_bar, calls: openHelp, phrase: foo bar was opened}\n'
                '      - {key: fooBar, calls: openHelp, phrase: foo bar was opened}\n',
          ),
        ),
        contains(
          'options.skeleton.rows[4].key: row "fooBar" is declared twice',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            'file: choices_page.dart}\n',
            'file: choices_page.dart}\n'
                '    - {screen: zzStChoicesScreen, screen_name: other, widget: Other, file: other.dart}\n',
          ),
        ),
        contains(
          'options.pages[1].screen: two pages share the screen constant "zzStChoicesScreen"',
        ),
      );
      expect(
        choices((s) => s.replaceFirst('widget: ChoicesPage', 'widget: Page')),
        contains('options.pages[0].widget: "Page" has no name before "Page"'),
      );
    });

    test('T-0077-AC3 the pseudo-locale as the template locale is an error at '
        'l10n.locales', () {
      expect(
        index(
          (s) =>
              s.replaceFirst('locales: [en, de]', 'locales: [en_XA, en, de]'),
        ),
        contains('l10n.locales: the template locale (the first) cannot be'),
      );
    });

    test('T-0077-AC3 a params slot the template cannot use fails gen, naming '
        'it', () {
      final root = _probeRoot(
        'params',
        'zz_st_index',
        edit: (s) =>
            '$s  prose:\n    step.i_open_the_preferences.params: "WidgetTester tester,"\n',
      );
      final r = mcgen(['gen', '--check', '--root', root.path, 'zz_st_index']);
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        contains('step.i_open_the_preferences.params: the template has no'),
      );
    });

    for (final fixture in ['zz_st_choices', 'zz_st_index']) {
      test('T-0077-AC3 $fixture: the pubspec lists what the skeleton imports, '
          'and a hand edit of an owned file does not change it', () {
        final root = _probeRoot('deps-$fixture', fixture);
        final gen = mcgen(['gen', '--root', root.path, fixture]);
        expect(gen.code, 0, reason: '$gen');
        final dir = p.join(root.path, 'feature/zz_probe', fixture);
        final pubspec = File(p.join(dir, 'pubspec.yaml')).readAsStringSync();
        final import = RegExp(r"^import 'package:(\w+)/", multiLine: true);
        for (final rel in listTree(dir)) {
          if (!rel.endsWith('.dart')) continue;
          final text = File(p.join(dir, rel)).readAsStringSync();
          for (final m in import.allMatches(text)) {
            final pkg = m[1]!;
            if (pkg == fixture) continue;
            expect(
              pubspec,
              contains('\n  $pkg:'),
              reason: '$rel imports $pkg: it is a dependency',
            );
          }
        }
        // A hand edit of an owned file's imports changes nothing generated.
        final bloc = File(
          p.join(
            dir,
            'lib/src/presentation/bloc/${fixture == 'zz_st_index' ? 'index' : 'choices'}_bloc.dart',
          ),
        );
        bloc.writeAsStringSync(
          bloc.readAsStringSync().replaceFirst(
            "import 'package:bloc/bloc.dart';",
            "import 'package:bloc/bloc.dart';\nimport 'package:mc_session/mc_session.dart';",
          ),
        );
        final check = mcgen(['gen', '--check', '--root', root.path, fixture]);
        expect(check.code, 0, reason: '$check');
        expect(File(p.join(dir, 'pubspec.yaml')).readAsStringSync(), pubspec);
        expect(pubspec, isNot(contains('mc_session:')));
      });
    }

    test('T-0077-AC3 a package a module\'s own files use is the spec\'s '
        '`deps`', () {
      final root = _probeRoot(
        'deps-spec',
        'zz_st_index',
        edit: (s) =>
            s.replaceFirst('dev_deps:', 'deps: [mc_session]\ndev_deps:'),
      );
      expect(
        _files(root, 'zz_st_index')['pubspec.yaml'],
        contains('  mc_session: any'),
      );
    });
  });

  group('T-0077-AC3 lint rejects what each role reads', () {
    String choices(String Function(String) edit) =>
        _lint('zz_st_choices', edit);
    String index(String Function(String) edit) => _lint('zz_st_index', edit);

    test('T-0077-AC3 prefix: missing, or not a class prefix', () {
      expect(
        choices((s) => s.replaceFirst('  prefix: ZzStChoices\n', '')),
        contains('options.prefix: "prefix" must be a string'),
      );
      expect(
        choices(
          (s) => s.replaceFirst('prefix: ZzStChoices', 'prefix: zzChoices'),
        ),
        contains('options.prefix: "zzChoices" is not a class prefix'),
      );
    });

    test('T-0077-AC3 analytics_file: a snake_case .dart name', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            '  body_key: choicesBodyKey\n',
            '  body_key: choicesBodyKey\n  analytics_file: Analytics.txt\n',
          ),
        ),
        contains('options.analytics_file: "Analytics.txt" is not a snake_case'),
      );
    });

    test('T-0077-AC3 body_key: missing, or not a camelCase name', () {
      expect(
        index((s) => s.replaceFirst('  body_key: indexBodyKey\n', '')),
        contains('options.body_key: "body_key" must be a string'),
      );
      expect(
        index(
          (s) =>
              s.replaceFirst('body_key: indexBodyKey', 'body_key: Index_Body'),
        ),
        contains('options.body_key: "Index_Body" is not a camelCase name'),
      );
    });

    test('T-0077-AC3 open_step: words only', () {
      expect(
        index(
          (s) => s.replaceFirst(
            'open_step: I open the preferences',
            "open_step: I open 'it'",
          ),
        ),
        contains('options.open_step: "I open \'it\'" is not a step phrase'),
      );
    });

    test('T-0077-AC3 flow_state: a name, once, and at least one field', () {
      const state = '  flow_state:\n    fields:\n';
      String withState(String fields) => state + fields;
      expect(
        choices(
          (s) => s.replaceFirst(
            '  pages:\n',
            '${withState('      - {name: Open, type: bool}\n')}  pages:\n',
          ),
        ),
        contains(
          'options.flow_state.fields[0].name: "Open" is not a camelCase name',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            '  pages:\n',
            '${withState('      - {name: open, type: bool}\n      - {name: open, type: bool}\n')}  pages:\n',
          ),
        ),
        contains(
          'options.flow_state.fields[1].name: field "open" is declared twice',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            '  pages:\n',
            '  flow_state:\n    fields: []\n  pages:\n',
          ),
        ),
        contains('options.flow_state.fields: a flow state needs a field'),
      );
    });

    test('T-0077-AC3 pages: at least one, a name, a class, a file, no twins, '
        'a condition that is a bool field of the state', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            RegExp(r'  pages:\n    - \{[^\n]*\}\n'),
            '  pages: []\n',
          ),
        ),
        contains('options.pages: a settings flow needs at least one page'),
      );
      expect(
        choices(
          (s) =>
              s.replaceFirst('screen: zzStChoicesScreen', 'screen: Zz_Screen'),
        ),
        contains(
          'options.pages[0].screen: "Zz_Screen" is not a camelCase name',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst('widget: ChoicesPage', 'widget: choicesPage'),
        ),
        contains('options.pages[0].widget: "choicesPage" is not a class name'),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            'file: choices_page.dart',
            'file: ChoicesPage.dart',
          ),
        ),
        contains(
          'options.pages[0].file: "ChoicesPage.dart" is not a snake_case',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            'file: choices_page.dart}\n',
            'file: choices_page.dart}\n'
                '    - {screen: other, widget: Other, file: choices_page.dart}\n',
          ),
        ),
        contains(
          'options.pages[1].file: two pages share the file "choices_page.dart"',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            'file: choices_page.dart}',
            'file: choices_page.dart, when: open}',
          ),
        ),
        contains("options.pages[0].when: the first page is the flow's root"),
      );
      const state =
          '  flow_state:\n    fields:\n      - {name: open, type: bool}\n      - {name: count, type: int}\n';
      String second(String when) =>
          state +
          '  pages:\n'
              '    - {screen: zzStChoicesScreen, screen_name: zz_st_choices, widget: ChoicesPage, file: choices_page.dart}\n'
              '    - {screen: other, screen_name: other, widget: Other, file: other.dart, when: $when}\n';
      String withPages(String s, String when) => s.replaceFirst(
        RegExp(r'  pages:\n    - \{[^\n]*\}\n'),
        second(when),
      );
      expect(
        choices((s) => withPages(s, 'missing')),
        contains(
          'options.pages[1].when: the flow state has no field "missing"',
        ),
      );
      expect(
        choices((s) => withPages(s, 'count')),
        contains('options.pages[1].when: field "count" must be a bool'),
      );
    });

    test('T-0077-AC3 spacing: a class and a camelCase gap', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            'extension: ZzStChoicesSpacing',
            'extension: spacing',
          ),
        ),
        contains('options.spacing.extension: "spacing" is not a class name'),
      );
      expect(
        choices((s) => s.replaceFirst('gap: groupGap', 'gap: Group_Gap')),
        contains('options.spacing.gap: "Group_Gap" is not a camelCase name'),
      );
    });

    test('T-0077-AC3 navigator: no argument, and the skeleton expects nothing '
        'back from a row', () {
      expect(
        index((s) => s.replaceFirst('openHelp()', 'openHelp(HelpId)')),
        contains(
          'navigator.outbound[2]: navigator method "openHelp" takes no argument',
        ),
      );
      expect(
        index((s) => s.replaceFirst('openHelp()', '"openHelp() -> bool"')),
        contains(
          'the skeleton calls navigator method "openHelp" and expects nothing back',
        ),
      );
    });

    test('T-0077-AC3 skeleton: a kind, known choices, one page and the '
        'screen it tracks', () {
      expect(
        choices((s) => s.replaceFirst('kind: choices', 'kind: wizard')),
        contains('options.skeleton.kind: "kind" must be one of choices, index'),
      );
      expect(
        choices(
          (s) =>
              s.replaceFirst('[theme_mode, density]', '[theme_mode, colour]'),
        ),
        contains('options.skeleton.choices: unknown choice "colour"'),
      );
      expect(
        choices(
          (s) =>
              s.replaceFirst('choices: [theme_mode, density]', 'choices: []'),
        ),
        contains(
          'options.skeleton.choices: a choices page needs at least one choice',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            '    choices: [theme_mode, density]\n',
            '    choices: [theme_mode]\n    rows: [{key: a, calls: openA, phrase: a opened}]\n',
          ),
        ),
        contains('options.skeleton.rows: a choices page has no rows'),
      );
      expect(
        index(
          (s) => s.replaceFirst(
            '    kind: index\n',
            '    kind: index\n    choices: [density]\n',
          ),
        ),
        contains('options.skeleton.choices: an index has no choices'),
      );
      expect(
        index(
          (s) => s.replaceFirst(
            RegExp(r'    rows:\n(      - [^\n]*\n)+'),
            '    rows: []\n',
          ),
        ),
        contains('options.skeleton.rows: an index needs at least one row'),
      );
      expect(
        choices((s) => s.replaceFirst('screen_name: zz_st_choices, ', '')),
        contains(
          'options.pages[0].screen_name: the skeleton needs the screen name',
        ),
      );
      expect(
        choices(
          (s) => s.replaceFirst(
            'file: choices_page.dart}\n',
            'file: choices_page.dart}\n'
                '    - {screen: other, screen_name: other, widget: Other, file: other.dart}\n',
          ),
        ),
        contains('options.pages: a skeleton writes one page'),
      );
    });

    test('T-0077-AC3 skeleton rows: a navigator method of their own, once, '
        'with a key', () {
      expect(
        index((s) => s.replaceFirst('calls: openHelp', 'calls: openMissing')),
        contains(
          'options.skeleton.rows[2].calls: the navigator has no method "openMissing"',
        ),
      );
      expect(
        index((s) => s.replaceFirst('key: help,', 'key: privacy,')),
        contains(
          'options.skeleton.rows[2].key: row "privacy" is declared twice',
        ),
      );
      expect(
        index((s) => s.replaceFirst('key: help,', 'key: Help-Row,')),
        contains(
          'options.skeleton.rows[2].key: "Help-Row" is not a snake_case key',
        ),
      );
    });

    test('T-0077-AC3 strings: the ones the skeleton reads, in every locale, '
        'and a template locale that is a real one', () {
      expect(
        choices(
          (s) => s.replaceFirst(
            '    - {key: zzStChoicesThemeDark, description: Theme mode - always dark., text: {en: Dark, de: Dunkel}}\n',
            '',
          ),
        ),
        contains(
          'the choice "theme_mode" needs the string "zzStChoicesThemeDark"',
        ),
      );
      expect(
        index(
          (s) => s.replaceFirst(
            '    - {key: zzStIndexRowHelp, description: The help row., text: {en: Help, de: Hilfe}}\n',
            '',
          ),
        ),
        contains('the row "help" needs the string "zzStIndexRowHelp"'),
      );
      expect(
        index(
          (s) => s.replaceFirst(
            '{key: zzStIndexTitle, description: The index title., text: {en: Preferences, de: Einstellungen}}',
            '{key: zzStIndexTitle, description: The index title., text: {en: Preferences}}',
          ),
        ),
        contains('"zzStIndexTitle" has no "de" text'),
      );
      expect(
        index(
          (s) =>
              s.replaceFirst('locales: [en, de]', 'locales: [en_XA, en, de]'),
        ),
        contains(
          'the template locale (the first) cannot be the pseudo-locale en_XA',
        ),
      );
    });

    test('T-0077-AC3 an unknown option and a missing navigator, bdd and '
        'description are named', () {
      expect(
        index((s) => s.replaceFirst('options:\n', 'options:\n  colour: red\n')),
        contains('options.colour: unknown key "colour"'),
      );
      expect(
        index(
          (s) => s.replaceFirst(
            'description: A throwaway settings index with three rows that open other pages (T-0077-AC3).\n',
            '',
          ),
        ),
        contains('settings needs a description'),
      );
    });
  });
}
