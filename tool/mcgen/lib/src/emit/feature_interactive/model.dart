// The interactive (IX) archetype's model (plan 01 sections 3.3 and 6.1,
// P2-07; ADR-0014, ADR-0017).
//
// An interactive feature plays a round: a setup page, a play page that wraps
// a pure-Dart engine, and a results page that posts the round pinned to the
// session epoch. The managed code is what every round shares:
//
//  - the play bloc: loading the round, the engine boundary (the bloc keeps
//    time, the engine judges), pausing while the app is in the background or
//    another screen covers the round or the quit dialog is open, the quit
//    confirmation, an optional hint behind a feature flag, analytics;
//  - the results bloc: the post pinned to the session epoch, sign-in, retry,
//    play again, one open per tap, the server's score over the engine's;
//  - the flow, its navigator, the barrel and the ids.
//
// What the engine is (its rules, its model, its painters, its setup page) is
// the module's own (`owned:`). `options` names those files and classes and
// gives the few Dart expressions the blocs need to talk to them.
//
// A *timed* round (`timed: true`) injects a ticker and runs a question clock
// that pauses; an untimed one has neither, and no pause events.

import 'package:mcgen/src/core/diagnostics.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/core/spec/spec.dart';
import 'package:mcgen/src/emit/common/options_reader.dart';
import 'package:mcgen/src/emit/feature_interactive/text.dart' show escapeTpl;

class IxId {
  const IxId(this.name, this.type, this.doc);

  final String name;
  final String type;
  final String? doc;

  String get file => '${snakeCase(name)}.dart';
}

/// A flow request field (`category`): a flow argument that picks the round.
class IxRequestField {
  const IxRequestField(this.name, this.type, this.doc);

  final String name;
  final String type;
  final String? doc;
}

/// A field of the play view: what the play page shows of the current step.
class IxViewField {
  const IxViewField(this.name, this.type, this.from, this.doc);

  final String name;
  final String type;

  /// The expression `_view()` reads it from.
  final String from;
  final String? doc;
}

class IxModel {
  IxModel._(this.spec);

  final ModuleSpec spec;

  late final String prefix;
  late final bool timed;
  late final List<IxId> ids;
  late final List<IxRequestField> request;
  late final Map<String, String> files;
  late final Map<String, String> names;
  late final Map<String, String> play;
  late final List<IxViewField> view;
  late final Map<String, String> results;
  late final Map<String, String> tests;
  late final Map<String, String> prose;
  late final int openGuardMs;

  // --- names ------------------------------------------------------------------
  String get module => spec.module;
  String get pascal => pascalCase(module);
  String get prefixSnake => snakeCase(prefix);
  String get navigator => spec.navigator!.name;
  String get flow => '${pascal}Flow';
  String get flowState => '${pascal}FlowState';
  String get repository => '${pascal}Repository';
  String get diInitializer => '${pascal}DIInitializer';
  String get rootImports => '${camelCase(module)}RootImports';
  String get l10nClass => '${pascal}L10n';
  String get playBloc => '${prefix}PlayBloc';
  String get playEvent => '${prefix}PlayEvent';
  String get playState => '${prefix}PlayState';
  String get resultsBloc => '${prefix}ResultsBloc';
  String get resultsEvent => '${prefix}ResultsEvent';
  String get resultsState => '${prefix}ResultsState';

  String uri(String underSrc) => 'package:$module/src/$underSrc';

  String name(String role) => names[role]!;
  String file(String role) => files[role]!;

  bool get hasHint =>
      play.containsKey('hint_offered') || play.containsKey('hint_flags_type');
  bool get hasTracker =>
      play.containsKey('on_started') ||
      play.containsKey('on_answered') ||
      play.containsKey('on_finished');
  bool get hasSession => true;

  /// The id type the results page opens: the argument of `results.open`.
  String get openId {
    for (final o in spec.navigator!.outbound) {
      if (o.name == results['open'] && o.args.length == 1) return o.args.single;
    }
    return '';
  }

  IxId? idOf(String name) {
    for (final i in ids) {
      if (i.name == name) return i;
    }
    return null;
  }

  /// The prose of [slot]: the spec's `options.prose`, else [fallback].
  String text(String slot, String fallback) {
    _consulted.add(slot);
    return prose[slot] ?? fallback;
  }

  String? optionalText(String slot) {
    _consulted.add(slot);
    return prose[slot];
  }

  final _consulted = <String>{};

  List<String> get unusedProse => [
    for (final k in prose.keys)
      if (!_consulted.contains(k)) k,
  ]..sort();

  String tag(String slot) {
    final t = tests[slot];
    return t == null ? '' : '$t ';
  }

  // --- parsing ------------------------------------------------------------------

  static IxModel parse(ModuleSpec spec) {
    final m = IxModel._(spec);
    final r = OptionsReader(spec.optionsNode, 'options')
      ..only(const [
        'prefix',
        'timed',
        'ids',
        'request',
        'files',
        'names',
        'play',
        'view',
        'results',
        'tests',
        'prose',
        'open_guard_ms',
      ]);
    m.prefix = r.str('prefix');
    m.timed = r.boolean('timed');
    m.openGuardMs = r.optInt('open_guard_ms') ?? 500;
    m.ids = r.items('ids', (x) {
      x.only(const ['name', 'type', 'doc']);
      return IxId(x.str('name'), x.str('type'), x.optStr('doc'));
    });
    m.request = r.items('request', (x) {
      x.only(const ['name', 'type', 'doc']);
      return IxRequestField(x.str('name'), x.str('type'), x.optStr('doc'));
    });
    String Function(String) esc = escapeTpl;
    Map<String, String> escaped(Map<String, String> x) => {
      for (final e in x.entries) e.key: esc(e.value),
    };
    m.files = r.strMap('files');
    m.names = r.strMap('names');
    m.play = escaped(r.strMap('play'));
    m.results = escaped(r.strMap('results'));
    m.tests = r.strMap('tests');
    m.prose = escaped(r.strMap('prose'));
    m.view = r.items('view', (x) {
      x.only(const ['name', 'type', 'from', 'doc']);
      return IxViewField(
        x.str('name'),
        x.str('type'),
        esc(x.str('from')),
        x.optStr('doc') == null ? null : esc(x.optStr('doc')!),
      );
    });
    return m;
  }

  /// The roles (keys) each map must hold.
  List<String> get fileRoles => [
    'engine',
    'models',
    'seeds',
    'analytics',
    if (timed) 'ticker',
    if (hasHint) 'flags',
  ];

  List<String> get nameRoles => [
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
    if (timed) ...['ticker', 'clock'],
  ];

  List<String> get playRoles => [
    'fetch',
    'fetch_args',
    'finished',
    'answer',
    'view_setup',
    if (hasTracker) ...['on_started', 'on_answered', 'on_finished'],
    if (hasHint) ...['hint_offered', 'hint_flags_type'],
  ];

  List<String> get resultsRoles => [
    'submit',
    'play_again',
    'server_type',
    'open',
    'round_id',
  ];

  static List<Diagnostic> lint(ModuleSpec spec) {
    final out = <Diagnostic>[];
    void err(String path, String message) => out.add(
      Diagnostic.at(
        spec.optionsNode ?? spec.node,
        code: 'interactive',
        message: message,
        file: spec.file,
        yamlPath: path,
      ),
    );
    void top(String path, String message) => out.add(
      Diagnostic.at(
        spec.node,
        code: 'interactive',
        message: message,
        file: spec.file,
        yamlPath: path,
      ),
    );
    if (spec.navigator == null)
      top('navigator', 'interactive needs a navigator');
    if (spec.l10n == null) top('l10n', 'interactive needs l10n strings');
    if (spec.bdd.isEmpty)
      top('bdd', 'interactive needs at least one BDD feature');
    if (spec.description == null)
      top('description', 'interactive needs a description (the pubspec)');
    if (out.isNotEmpty) return out;
    final IxModel m;
    try {
      m = parse(spec);
    } on OptionsError catch (e) {
      out.add(
        Diagnostic.at(
          e.node,
          code: 'interactive',
          message: e.message,
          file: spec.file,
          yamlPath: e.path,
        ),
      );
      return out;
    }
    final ident = RegExp(r'^[A-Za-z_][A-Za-z0-9_]*$');
    final lowerCamel = RegExp(r'^[a-z][A-Za-z0-9]*$');
    final path = RegExp(r'^[a-z0-9_]+(/[a-z0-9_]+)*\.dart$');
    if (!RegExp(r'^[A-Z][A-Za-z0-9]*$').hasMatch(m.prefix)) {
      err('options.prefix', '"${m.prefix}" is not a PascalCase prefix');
    }
    for (final k in m.files.keys) {
      if (!m.fileRoles.contains(k)) {
        err(
          'options.files.$k',
          'unknown key "$k" for ${m.timed ? 'a timed' : 'an untimed'} round${m.hasHint ? '' : ' without a hint'}',
        );
      } else if (!path.hasMatch(m.files[k]!)) {
        err(
          'options.files.$k',
          '"${m.files[k]}" is not a path under lib/src/ ending in .dart',
        );
      }
    }
    for (final k in m.names.keys) {
      if (!m.nameRoles.contains(k)) {
        err(
          'options.names.$k',
          'unknown key "$k" for ${m.timed ? 'a timed' : 'an untimed'} round',
        );
      } else if (!ident.hasMatch(m.names[k]!)) {
        err('options.names.$k', '"${m.names[k]}" is not a Dart identifier');
      }
    }
    for (final (i, f) in m.request.indexed) {
      if (!lowerCamel.hasMatch(f.name)) {
        err(
          'options.request[$i].name',
          '"${f.name}" is not a lower camel case name',
        );
      }
    }
    for (final (i, f) in m.view.indexed) {
      if (!lowerCamel.hasMatch(f.name)) {
        err(
          'options.view[$i].name',
          '"${f.name}" is not a lower camel case name',
        );
      }
    }
    for (final (i, id) in m.ids.indexed) {
      if (!RegExp(r'^[A-Z][A-Za-z0-9]*$').hasMatch(id.name)) {
        err('options.ids[$i].name', '"${id.name}" is not a PascalCase name');
      }
    }
    for (final k in const ['fetch']) {
      final v = m.play[k];
      if (v != null && !ident.hasMatch(v)) {
        err('options.play.$k', '"$v" is not a Dart identifier');
      }
    }
    final openMethod = m.results['open'];
    if (openMethod != null && !lowerCamel.hasMatch(openMethod)) {
      err('options.results.open', '"$openMethod" is not a method name');
    }
    // The results events are start, save, retry and playAgain: the open
    // event is named after its navigator method and must not collide.
    if (const ['start', 'save', 'retry', 'playAgain'].contains(openMethod)) {
      err(
        'options.results.open',
        '"$openMethod" is the name of a results event; name the navigator '
            'method otherwise',
      );
    }
    const flowMembers = [
      'navigator',
      'clock',
      'nextSeed',
      'seed',
      'key',
      'linked',
      'build',
      'hashCode',
      'runtimeType',
      'toString',
    ];
    for (final (i, f) in m.request.indexed) {
      if (flowMembers.contains(f.name)) {
        err(
          'options.request[$i].name',
          '"${f.name}" is a member of the flow; name the request field '
              'otherwise',
        );
      }
    }
    final type = RegExp(r'^[A-Za-z_][A-Za-z0-9_]*(<[A-Za-z0-9_<>?, ]+>)?\??$');
    void typed(String path, String? value) {
      if (value != null && !type.hasMatch(value)) {
        err(path, '"$value" is not a Dart type');
      }
    }

    for (final (i, id) in m.ids.indexed) {
      typed('options.ids[$i].type', id.type);
    }
    for (final (i, f) in m.request.indexed) {
      typed('options.request[$i].type', f.type);
    }
    for (final (i, f) in m.view.indexed) {
      typed('options.view[$i].type', f.type);
    }
    typed('options.play.hint_flags_type', m.play['hint_flags_type']);
    typed('options.results.server_type', m.results['server_type']);
    if (m.timed && m.view.isNotEmpty) {
      for (final need in const ['remainingMs', 'paused']) {
        if (!m.view.any((v) => v.name == need)) {
          err('options.view', 'a timed round needs the view field "$need"');
        }
      }
    }
    for (final role in m.fileRoles) {
      if (!m.files.containsKey(role)) {
        err('options.files.$role', 'options.files needs "$role"');
      }
    }
    for (final role in m.nameRoles) {
      if (!m.names.containsKey(role)) {
        err('options.names.$role', 'options.names needs "$role"');
      }
    }
    for (final role in m.playRoles) {
      if (!m.play.containsKey(role)) {
        err('options.play.$role', 'options.play needs "$role"');
      }
    }
    for (final role in m.resultsRoles) {
      if (!m.results.containsKey(role)) {
        err('options.results.$role', 'options.results needs "$role"');
      }
    }
    if (m.request.isEmpty)
      err('options.request', 'options.request needs at least one field');
    if (m.view.isEmpty)
      err('options.view', 'options.view needs the play view fields');
    final viewNames = {for (final v in m.view) v.name};
    if (!viewNames.contains('confirmingQuit')) {
      err('options.view', 'options.view needs the field "confirmingQuit"');
    }
    final methods = {for (final o in spec.navigator!.outbound) o.name: o};
    final openName = m.results['open'];
    if (openName != null) {
      final o = methods[openName];
      if (o == null) {
        err('options.results.open', 'the navigator has no method "$openName"');
      } else if (o.args.length != 1 || m.idOf(o.args.single) == null) {
        err(
          'options.results.open',
          'navigator method "$openName" must take one id type of options.ids',
        );
      }
    }
    final signIn = methods['requestSignIn'];
    if (signIn == null ||
        signIn.args.isNotEmpty ||
        '${signIn.returns}' != 'Future<bool>') {
      err(
        'navigator',
        'an interactive navigator needs requestSignIn() -> Future<bool> '
            '(plan 01 section 6.1)',
      );
    }
    final argTypes = {for (final o in spec.navigator!.outbound) ...o.args};
    final idNames = {for (final i in m.ids) i.name};
    for (final a in argTypes.difference(idNames)) {
      err('options.ids', 'the navigator takes "$a", which options.ids lacks');
    }
    for (final i in idNames.difference(argTypes)) {
      err(
        'options.ids',
        'options.ids has "$i", which no navigator method takes',
      );
    }
    for (final k in m.play.keys) {
      if (!const [
        'fetch',
        'fetch_args',
        'finished',
        'answer',
        'view_setup',
        'on_started',
        'on_answered',
        'on_finished',
        'hint_offered',
        'hint_flags_type',
      ].contains(k)) {
        err('options.play.$k', 'unknown key "$k"');
      }
    }
    for (final k in m.results.keys) {
      if (!const [
        'submit',
        'play_again',
        'server_type',
        'open',
        'round_id',
      ].contains(k)) {
        err('options.results.$k', 'unknown key "$k"');
      }
    }
    final strings = {
      for (final s in spec.l10n?.strings ?? const <L10nStringSpec>[]) s.key: s,
    };
    final locales = spec.l10n?.locales ?? const [];
    if (locales.isNotEmpty && locales.first == 'en_XA') {
      err(
        'l10n.locales',
        'the template locale (the first) cannot be the pseudo-locale en_XA',
      );
    }
    for (final s in strings.values) {
      for (final l in locales) {
        if (l != 'en_XA' && !s.text.containsKey(l)) {
          err('${s.path}.text', '"${s.key}" has no "$l" text');
        }
      }
      for (final l in s.text.keys) {
        if (!locales.contains(l)) {
          err(
            '${s.path}.text',
            '"${s.key}" has "$l" text, but "$l" is not in l10n.locales',
          );
        }
      }
    }
    return out;
  }
}
