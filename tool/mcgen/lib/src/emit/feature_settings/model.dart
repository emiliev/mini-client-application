// The settings (ST) archetype's model (plan 01 section 3.3, P2-05, T-0077).
//
// A settings feature is a flow of one or more settings pages whose values
// live outside it (an app-wide port, the session, the config): the flow
// holds almost no state, its blocs show what the port says and change it,
// and what leaves the feature (a sign-in, a sign-out, another page) goes
// through the navigator. Two exemplars: `settings_appearance` (choices bound
// to the app-wide appearance, with a sync status and an "About" page inside
// the flow) and `settings_home` (an index with an account row, an appearance
// row and About).
//
// What every settings feature shares is rendered from the spec: the barrel,
// DI, the navigator, the flow state, the flow, the spacing extension, the
// ARBs, pubspec, the `.feature` files and the sign-in steps. What a page
// does with its port is hand-written (`owned:`): the blocs, the pages and
// widgets, the domain, the analytics file, the test env and the contract
// and flow-scope tests. A module with a `skeleton` section gets a first
// write of those (owned afterwards): a page of choices over
// `mc_appearance`, or an index of rows that open other pages.
//
// `BUILD.bazel` and `lib/src/di/flow_scope.dart` are not emitted
// (ADR-0018): run `mcgen wire` and `mcgen buildgen` after `gen`.

import 'package:mcgen/src/core/diagnostics.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/core/spec/spec.dart';
import 'package:mcgen/src/core/spec/types.dart';
import 'package:mcgen/src/emit/common/bdd.dart';
import 'package:mcgen/src/emit/common/options_reader.dart';
import 'package:yaml/yaml.dart';

/// One field of the flow state.
class StField {
  const StField(this.name, this.type, this.defaultValue, this.doc);

  final String name;
  final String type;

  /// A Dart expression (`false`), or null.
  final String? defaultValue;
  final String? doc;
}

/// A page of the flow.
class StPage {
  const StPage({
    required this.screen,
    required this.screenName,
    required this.widget,
    required this.file,
    this.when,
  });

  /// The Dart constant that names the page and the screen (`settingsScreen`).
  final String screen;

  /// The screen name it holds (`settings_appearance`); the skeleton writes
  /// the constant from it.
  final String? screenName;
  final String widget;

  /// The page's file under `lib/src/presentation/page/`.
  final String file;

  /// The flow state's bool field that shows the page; null: always.
  final String? when;
}

/// The spacing extension (ADR-0013): gaps that follow the app's density.
class StSpacing {
  const StSpacing({
    required this.extension,
    required this.gap,
    required this.word,
  });

  /// The extension's name (`SettingsSpacing`).
  final String extension;

  /// The gap between two sections (`groupGap`, `sectionGap`).
  final String gap;

  /// What the sections are called (`group`, `section`).
  final String word;
}

/// What a choice of the skeleton's choices page is: the app-wide
/// appearance's vocabulary (`mc_appearance`).
enum StChoice {
  themeMode('theme_mode', 'Theme', 'AppearanceThemeMode', [
    'system',
    'light',
    'dark',
  ]),
  density('density', 'Density', 'AppearanceDensity', [
    'comfortable',
    'compact',
  ]),
  reduceMotion('reduce_motion', 'ReduceMotion', 'bool', []);

  const StChoice(this.wire, this.strings, this.type, this.options);

  final String wire;

  /// The l10n key infix: `<prefix><strings>Header`, `<prefix><strings><Value>`.
  final String strings;
  final String type;
  final List<String> options;

  String get camel => camelCase(wire);
  String get pascal => pascalCase(wire);
}

/// A row of the skeleton's index: a tap calls one navigator method.
class StRow {
  const StRow({required this.key, required this.calls, required this.phrase});

  /// The row's key and l10n infix (`appearance`): the string is
  /// `<prefix>Row<Key>`.
  final String key;

  /// The navigator method (no argument, `void`).
  final String calls;

  /// How the BDD step names the call: `<phrase> {n} time`.
  final String phrase;
}

enum StKind { choicesPage, indexPage }

/// The steps whose templates read the sign-in half of the env: a module that
/// uses one needs `requestSignIn` on its navigator.
const signInSteps = {
  'signing_in_fails',
  'signing_in_is_cancelled',
  'signing_in_succeeds_as',
  'signs_in_elsewhere',
  'the_app_was_asked_to_sign_in_time',
  'the_app_was_asked_to_sign_in_times',
};

class StModel {
  StModel._(this.spec);

  final ModuleSpec spec;

  late final String prefix;
  late final String analyticsFile;
  late final String bodyKey;

  /// The phrase of the step that opens the flow (`I open the settings`), or
  /// null when the module writes that step by hand.
  late final String? openStep;
  late final List<StField>? stateFields;
  late final List<StPage> pages;
  late final StSpacing? spacing;
  late final StKind? kind;
  late final List<StChoice> choices;
  late final List<StRow> rows;
  late final Map<String, String> tags;
  late final Map<String, String> prose;

  // --- names ----------------------------------------------------------------
  String get module => spec.module;
  String get prefixCamel => camelCase(prefix);
  String get navigator => spec.navigator!.name;
  String get flow => '${prefix}Flow';
  String get flowState => '${prefix}FlowState';
  String get diInitializer => '${prefix}DIInitializer';
  String get l10nClass => '${prefix}L10n';
  String get rootImports => '${prefixCamel}RootImports';

  /// The l10n key of [suffix] (`Title` -> `settingsAppearanceTitle`).
  String key(String suffix) => '$prefixCamel$suffix';

  bool get hasSignIn =>
      spec.navigator!.outbound.any((o) => o.name == 'requestSignIn');

  /// The prose of [slot]: the spec's `options.prose`, else [fallback].
  String text(String slot, String fallback) {
    _consulted.add(slot);
    return prose[slot] ?? fallback;
  }

  /// The prose of [slot], or null when the spec gives none.
  String? optionalText(String slot) {
    _consulted.add(slot);
    return prose[slot];
  }

  final _consulted = <String>{};

  /// `options.prose` slots no template asked for.
  List<String> get unusedProse => [
    for (final k in prose.keys)
      if (!_consulted.contains(k)) k,
  ]..sort();

  /// The AC tag a test name starts with, plus a space; empty when untagged.
  String tag(String slot) {
    final t = tags[slot];
    return t == null ? '' : '$t ';
  }

  // --- parsing ----------------------------------------------------------------

  /// Reads `spec.options`. Throws [OptionsError] on the first problem.
  static StModel parse(ModuleSpec spec) {
    final m = StModel._(spec);
    final r = OptionsReader(spec.optionsNode, 'options');
    m.prefix = r.str('prefix');
    m.analyticsFile = r.str('analytics_file', '${spec.module}_analytics.dart');
    m.bodyKey = r.str('body_key');
    m.openStep = r.optStr('open_step');
    final fs = r.child('flow_state');
    m.stateFields = !fs.isPresent
        ? null
        : fs.items(
            'fields',
            (x) {
              x.only(const ['name', 'type', 'default', 'doc']);
              return StField(
                x.str('name'),
                x.str('type'),
                x.optStr('default'),
                x.optStr('doc'),
              );
            },
          );
    fs.only(const ['fields']);
    m.pages = r.items('pages', (x) {
      x.only(const ['screen', 'screen_name', 'widget', 'file', 'when']);
      return StPage(
        screen: x.str('screen'),
        screenName: x.optStr('screen_name'),
        widget: x.str('widget'),
        file: x.str('file'),
        when: x.optStr('when'),
      );
    });
    final sp = r.child('spacing');
    m.spacing = !sp.isPresent
        ? null
        : () {
            sp.only(const ['extension', 'gap', 'word']);
            return StSpacing(
              extension: sp.str('extension'),
              gap: sp.str('gap'),
              word: sp.str('word', 'group'),
            );
          }();
    final sk = r.child('skeleton');
    if (!sk.isPresent) {
      m.kind = null;
      m.choices = const [];
      m.rows = const [];
    } else {
      sk.only(const ['kind', 'choices', 'rows']);
      final kind = sk.str('kind');
      m.kind = switch (kind) {
        'choices' => StKind.choicesPage,
        'index' => StKind.indexPage,
        _ => null,
      };
      if (m.kind == null) {
        sk.fail('kind', '"kind" must be one of choices, index');
      }
      m.choices = [
        for (final c in sk.strList('choices'))
          StChoice.values.where((v) => v.wire == c).firstOrNull ??
              sk.fail(
                'choices',
                'unknown choice "$c": one of ${StChoice.values.map((v) => v.wire).join(', ')}',
              ),
      ];
      m.rows = sk.items('rows', (x) {
        x.only(const ['key', 'calls', 'phrase']);
        return StRow(
          key: x.str('key'),
          calls: x.str('calls'),
          phrase: x.str('phrase'),
        );
      });
    }
    final t = r.child('tests');
    t.only(const ['tags']);
    m.tags = t.strMap('tags');
    m.prose = r.strMap('prose');
    r.only(const [
      'prefix',
      'analytics_file',
      'body_key',
      'open_step',
      'flow_state',
      'pages',
      'spacing',
      'skeleton',
      'tests',
      'prose',
    ]);
    return m;
  }

  /// Archetype lint: the options parse, and every role the emitters read is
  /// there and consistent.
  static List<Diagnostic> lint(ModuleSpec spec) {
    final out = <Diagnostic>[];
    void err(YamlNode? node, String path, String message) => out.add(
      Diagnostic.at(
        node ?? spec.node,
        code: 'settings',
        message: message,
        file: spec.file,
        yamlPath: path,
      ),
    );
    if (spec.navigator == null) {
      err(spec.node, 'navigator', 'settings needs a navigator');
    }
    if (spec.l10n == null) {
      err(spec.node, 'l10n', 'settings needs l10n strings');
    }
    if (spec.bdd.isEmpty) {
      err(spec.node, 'bdd', 'settings needs at least one BDD feature');
    }
    if (spec.description == null) {
      err(spec.node, 'description', 'settings needs a description');
    }
    final StModel m;
    try {
      m = parse(spec);
    } on OptionsError catch (e) {
      err(e.node, e.path, e.message);
      return out;
    } on FormatException catch (e) {
      err(spec.optionsNode, 'options', e.message);
      return out;
    }
    if (out.isNotEmpty) return out;
    final node = spec.optionsNode;
    final ident = RegExp(r'^[a-z][A-Za-z0-9]*$');
    final klass = RegExp(r'^[A-Z][A-Za-z0-9]*$');
    if (!klass.hasMatch(m.prefix)) {
      err(
        node,
        'options.prefix',
        '"${m.prefix}" is not a class prefix (PascalCase)',
      );
    }
    if (!m.analyticsFile.endsWith('.dart') ||
        !RegExp(r'^[a-z][a-z0-9_]*\.dart$').hasMatch(m.analyticsFile)) {
      err(
        node,
        'options.analytics_file',
        '"${m.analyticsFile}" is not a snake_case .dart file name',
      );
    }
    if (!ident.hasMatch(m.bodyKey)) {
      err(node, 'options.body_key', '"${m.bodyKey}" is not a camelCase name');
    }
    final open = m.openStep;
    if (open != null && !RegExp(r'^[A-Za-z][A-Za-z0-9 ]*$').hasMatch(open)) {
      err(
        node,
        'options.open_step',
        '"$open" is not a step phrase (words only)',
      );
    }
    final fields = m.stateFields;
    final names = <String>{};
    for (final (i, f) in (fields ?? const <StField>[]).indexed) {
      if (!ident.hasMatch(f.name)) {
        err(
          node,
          'options.flow_state.fields[$i].name',
          '"${f.name}" is not a camelCase name',
        );
      }
      if (f.defaultValue == null && !f.type.endsWith('?')) {
        err(
          node,
          'options.flow_state.fields[$i].default',
          'field "${f.name}" is not nullable and has no default: the flow builds its state with none',
        );
      }
      if (!names.add(f.name)) {
        err(
          node,
          'options.flow_state.fields[$i].name',
          'field "${f.name}" is declared twice',
        );
      }
    }
    if (fields != null && fields.isEmpty) {
      err(
        node,
        'options.flow_state.fields',
        'a flow state needs a field (leave `flow_state` out for none)',
      );
    }
    if (m.pages.isEmpty) {
      err(node, 'options.pages', 'a settings flow needs at least one page');
    }
    final files = <String>{};
    final screens = <String>{};
    for (final (i, p) in m.pages.indexed) {
      if (!ident.hasMatch(p.screen)) {
        err(
          node,
          'options.pages[$i].screen',
          '"${p.screen}" is not a camelCase name',
        );
      }
      if (p.widget == 'Page') {
        err(
          node,
          'options.pages[$i].widget',
          '"Page" has no name before "Page": the skeleton names its bloc after the widget',
        );
      }
      if (!klass.hasMatch(p.widget)) {
        err(
          node,
          'options.pages[$i].widget',
          '"${p.widget}" is not a class name',
        );
      }
      if (!RegExp(r'^[a-z][a-z0-9_]*\.dart$').hasMatch(p.file)) {
        err(
          node,
          'options.pages[$i].file',
          '"${p.file}" is not a snake_case .dart file name',
        );
      }
      if (!screens.add(p.screen)) {
        err(
          node,
          'options.pages[$i].screen',
          'two pages share the screen constant "${p.screen}"',
        );
      }
      if (!files.add(p.file)) {
        err(
          node,
          'options.pages[$i].file',
          'two pages share the file "${p.file}"',
        );
      }
      final w = p.when;
      if (i == 0 && w != null) {
        err(
          node,
          'options.pages[0].when',
          'the first page is the flow\'s root: it is always shown',
        );
      }
      if (w != null) {
        final f = (fields ?? const <StField>[])
            .where((x) => x.name == w)
            .firstOrNull;
        if (f == null) {
          err(
            node,
            'options.pages[$i].when',
            'the flow state has no field "$w"',
          );
        } else if (f.type != 'bool') {
          err(node, 'options.pages[$i].when', 'field "$w" must be a bool');
        }
      }
    }
    final sp = m.spacing;
    if (sp != null) {
      if (!klass.hasMatch(sp.extension)) {
        err(
          node,
          'options.spacing.extension',
          '"${sp.extension}" is not a class name',
        );
      }
      if (!ident.hasMatch(sp.gap)) {
        err(node, 'options.spacing.gap', '"${sp.gap}" is not a camelCase name');
      }
    }
    final signIn = (spec.navigator?.outbound ?? const <Signature>[])
        .where((o) => o.name == 'requestSignIn')
        .firstOrNull;
    if (signIn != null &&
        (signIn.returns?.toString() != 'bool' || signIn.args.isNotEmpty)) {
      err(
        node,
        'navigator.outbound',
        'requestSignIn must be `requestSignIn() -> bool`: the sign-in steps and the env read its answer',
      );
    }
    if (signIn == null) {
      final used = {for (final l in allSteps(spec.bdd)) stepFileName(l)};
      for (final step in signInSteps.where(used.contains)) {
        err(
          spec.optionsNode,
          'navigator.outbound',
          'the step "$step" needs `requestSignIn() -> bool` on the navigator',
        );
      }
    }
    final methods = {
      for (final o in spec.navigator?.outbound ?? const <Signature>[])
        o.name: o,
    };
    for (final (i, o)
        in (spec.navigator?.outbound ?? const <Signature>[]).indexed) {
      if (o.args.isNotEmpty) {
        err(
          node,
          'navigator.outbound[$i]',
          'navigator method "${o.name}" takes no argument: a settings navigator hands over, it does not pass ids',
        );
      }
    }
    final strings = {
      for (final s in spec.l10n?.strings ?? const <L10nStringSpec>[]) s.key: s,
    };
    final locales = spec.l10n?.locales ?? const [];
    if (locales.isNotEmpty && locales.first == 'en_XA') {
      err(
        spec.l10n!.node,
        'l10n.locales',
        'the template locale (the first) cannot be the pseudo-locale en_XA',
      );
    }
    for (final s in strings.values) {
      for (final l in locales) {
        if (l != 'en_XA' && !s.text.containsKey(l)) {
          err(s.node, '${s.path}.text', '"${s.key}" has no "$l" text');
        }
      }
      for (final l in s.text.keys) {
        if (!locales.contains(l)) {
          err(
            s.node,
            '${s.path}.text',
            '"${s.key}" has "$l" text, but "$l" is not in l10n.locales',
          );
        }
      }
    }
    if (m.kind != null) {
      // The skeleton reads these strings and navigator methods.
      void needString(String suffix, String path) {
        if (!strings.containsKey(m.key(suffix))) {
          err(
            spec.node,
            'l10n.strings',
            'the $path needs the string "${m.key(suffix)}"',
          );
        }
      }

      needString('Title', 'skeleton');
      if (m.pages.length != 1) {
        err(
          node,
          'options.pages',
          'a skeleton writes one page; a module with more pages writes the others by hand',
        );
      }
      for (final (i, p) in m.pages.indexed) {
        if (p.screenName == null) {
          err(
            node,
            'options.pages[$i].screen_name',
            'the skeleton needs the screen name the page tracks',
          );
        }
      }
      for (final (i, o)
          in (spec.navigator?.outbound ?? const <Signature>[]).indexed) {
        if (o.name != 'requestSignIn' && o.returns != null) {
          err(
            node,
            'navigator.outbound[$i]',
            'the skeleton calls navigator method "${o.name}" and expects nothing back',
          );
        }
      }
      switch (m.kind!) {
        case StKind.choicesPage:
          if (m.choices.isEmpty) {
            err(
              node,
              'options.skeleton.choices',
              'a choices page needs at least one choice',
            );
          }
          if (m.rows.isNotEmpty) {
            err(node, 'options.skeleton.rows', 'a choices page has no rows');
          }
          final seen = <StChoice>{};
          for (final (i, c) in m.choices.indexed) {
            if (!seen.add(c)) {
              err(
                node,
                'options.skeleton.choices[$i]',
                'choice "${c.wire}" is listed twice',
              );
            }
          }
          for (final c in m.choices) {
            if (c.options.isEmpty) {
              needString(c.strings, 'choice "${c.wire}"');
            } else {
              needString('${c.strings}Header', 'choice "${c.wire}"');
              for (final v in c.options) {
                needString(
                  '${c.strings}${pascalCase(v)}',
                  'choice "${c.wire}"',
                );
              }
            }
          }
        case StKind.indexPage:
          if (m.rows.isEmpty) {
            err(
              node,
              'options.skeleton.rows',
              'an index needs at least one row',
            );
          }
          if (m.choices.isNotEmpty) {
            err(node, 'options.skeleton.choices', 'an index has no choices');
          }
          final keys = <String>{};
          for (final (i, row) in m.rows.indexed) {
            if (!ident.hasMatch(row.key) &&
                !RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(row.key)) {
              err(
                node,
                'options.skeleton.rows[$i].key',
                '"${row.key}" is not a snake_case key',
              );
            }
            if (!keys.add(pascalCase(row.key))) {
              err(
                node,
                'options.skeleton.rows[$i].key',
                'row "${row.key}" is declared twice',
              );
            }
            final call = methods[row.calls];
            if (call == null) {
              err(
                node,
                'options.skeleton.rows[$i].calls',
                'the navigator has no method "${row.calls}"',
              );
            } else if (call.args.isNotEmpty || call.returns != null) {
              err(
                node,
                'options.skeleton.rows[$i].calls',
                'navigator method "${row.calls}" must take no argument and return nothing: a row opens a page',
              );
            }
            needString('Row${pascalCase(row.key)}', 'row "${row.key}"');
          }
      }
    }
    return out;
  }
}
