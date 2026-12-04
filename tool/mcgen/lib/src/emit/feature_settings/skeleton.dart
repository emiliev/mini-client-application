// The module's own files, written once for a new settings module
// (`options.skeleton`, ADR-0017): the analytics file (the screen names), the
// bloc and its events and state, the page, the test env, the architecture
// test and the steps about the page itself. All are owned from the first
// write: an exemplar writes its own and sets no skeleton.
//
// Two kinds, the two settings pages the exemplars show:
// - `choices`: a page of choices bound to the app-wide appearance
//   (`mc_appearance`): each choice is a theme mode, a density or a reduce
//   motion switch, applied app-wide at once;
// - `index`: a list of rows, each of which calls one navigator method (it
//   opens another page).
//
// The skeleton is a working page, the shape a module's hand-written files
// start from. It has no sync status, no save-failure banner and no account
// row: those are what the exemplars add by hand.

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/emit/common/bdd.dart';
import 'package:mcgen/src/emit/feature_dashboard/text.dart'
    show sortPackageImports;
import 'package:mcgen/src/emit/feature_settings/model.dart';
import 'package:mcgen/src/emit/feature_settings/text.dart';

/// Builds a step file from its usage line.
typedef StepBuilder = String Function(String usage);

String _base(StModel m) {
  final w = m.pages.first.widget;
  return w.endsWith('Page') ? w.substring(0, w.length - 4) : w;
}

String _stem(StModel m) => snakeCase(_base(m));

/// The outbound methods other than `requestSignIn`: the rows' calls.
List<String> _calls(StModel m) => [
  for (final o in m.spec.navigator!.outbound)
    if (o.name != 'requestSignIn') o.name,
];

/// The packages the skeleton's own files import: what pubspec.yaml lists for
/// them. Fixed by the kind, not read from the files, which are the module's
/// own after the first write (a package they use later is the spec's `deps`).
/// A test checks that this covers what the skeleton imports.
({Set<String> lib, Set<String> test}) skeletonPackages(StModel m) {
  final choices = m.kind == StKind.choicesPage;
  return (
    lib: {
      'bloc',
      'flutter',
      'flutter_bloc',
      'injectable',
      'mc_bloc_kit',
      'mc_ds_navigation',
      'mc_feature_flow',
      'mc_monitoring',
      if (choices) ...['mc_appearance', 'mc_ds_feedback'],
    },
    test: {
      'flutter',
      'flutter_test',
      'mc_test_utils',
      'mocktail',
      'test',
      if (m.hasSignIn) ...['mc_api_auth', 'mc_di', 'mc_fixtures_identity'],
      if (choices) ...['mc_appearance', 'mc_di'],
    },
  );
}

void emitSkeleton(Out ctx, StModel m) {
  final bloc = '${_base(m)}Bloc';
  final event = '${_base(m)}Event';
  final state = '${_base(m)}State';
  final stem = _stem(m);
  final vars = {
    'module': m.module,
    'Module': m.prefix,
    'prefixCamel': m.prefixCamel,
    'L10n': m.l10nClass,
    'Nav': m.navigator,
    'Bloc': bloc,
    'Event': event,
    'State': state,
    'Base': _base(m),
    'stem': stem,
    'Page': m.pages.first.widget,
    'body_key': m.bodyKey,
  };
  // The module's own imports follow fixed ones in the templates: a module
  // whose name sorts before `mc_` (`developer_menu`) must import itself
  // first (`directives_ordering`, F-0087 section 12).
  void own(String path, String text, {required bool owned}) => ctx.file(
    path,
    path.endsWith('.dart') ? sortPackageImports(text) : text,
    owned: owned,
  );
  own(
    'lib/src/domain/${m.analyticsFile}',
    '${[
      for (final p in m.pages) '/// The screen name of the page `${p.widget}`: its `McFlowPage` name, which\n'
            '/// `AnalyticsFlowObserver` tracks (ADR-0012).\n'
            'const String ${p.screen} = ${dartString(p.screenName!)};',
    ].join('\n\n')}\n',
    owned: true,
  );
  final choices = m.kind == StKind.choicesPage;
  own(
    'lib/src/presentation/bloc/${stem}_bloc.dart',
    choices ? _choicesBloc(m, vars) : _indexBloc(m, vars),
    owned: true,
  );
  own(
    'lib/src/presentation/bloc/${stem}_event.dart',
    choices ? _choicesEvent(m, vars) : _indexEvent(m, vars),
    owned: true,
  );
  own(
    'lib/src/presentation/bloc/${stem}_state.dart',
    choices ? _choicesState(vars) : _indexState(vars),
    owned: true,
  );
  own(
    'lib/src/presentation/page/${m.pages.first.file}',
    choices ? _choicesPage(m, vars) : _indexPage(m, vars),
    owned: true,
  );
  own(
    'test/feature/util/${m.module}_env.dart',
    _env(m, vars),
    owned: true,
  );
  own(
    'test/architecture/architecture_test.dart',
    tpl(_archTemplate, {
      'dir': m.spec.moduleDir,
      'module': m.module,
      'tag': m.tag('architecture'),
      'shown': [m.flow, m.navigator].map((s) => "'$s'").join(', '),
    }),
    owned: true,
  );
}

// --- choices -----------------------------------------------------------------

String _choicesBloc(StModel m, Map<String, String> v) {
  final b = StringBuffer();
  for (final c in m.choices) {
    switch (c) {
      case StChoice.themeMode:
        b.writeln('''
      case ${v['Base']}SetThemeMode(:final mode):
        if (_appearance.snapshot.preferences.themeMode != mode) {
          unawaited(_appearance.change(themeMode: mode));
        }
        _show(emit);''');
      case StChoice.density:
        b.writeln('''
      case ${v['Base']}SetDensity(:final density):
        if (_appearance.snapshot.preferences.density != density) {
          unawaited(_appearance.change(density: density));
        }
        _show(emit);''');
      case StChoice.reduceMotion:
        b.writeln('''
      case ${v['Base']}SetReduceMotion(:final on):
        if (_appearance.snapshot.preferences.reduceMotion != on) {
          unawaited(_appearance.change(reduceMotion: on));
        }
        _show(emit);''');
    }
  }
  return tpl(
    r'''
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_appearance/mc_appearance.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part '<<stem>>_event.dart';
part '<<stem>>_state.dart';

/// The settings page's bloc: shows the app-wide appearance
/// (`AppearanceSettings`, ADR-0013) and changes it. It holds no copy of its
/// own: every state is the appearance's snapshot, so a change made anywhere
/// shows here at once. A choice equal to the current value does nothing.
@injectable
final class <<Bloc>> extends McBloc<<<Event>>, <<State>>> {
  <<Bloc>>(this._appearance, Monitoring monitoring)
    : super(const <<Base>>Loading(), monitoring: monitoring) {
    on<<<Event>>>(_onEvent);
  }

  final AppearanceSettings _appearance;

  StreamSubscription<AppearanceSnapshot>? _changes;

  void _onEvent(<<Event>> event, Emitter<<<State>>> emit) {
    switch (event) {
      case <<Base>>Load():
        _changes ??= _appearance.changes.listen((_) {
          // Not after the page was left: a closed bloc takes no events.
          if (!isClosed) {
            add(const <<Base>>Changed());
          }
        });
        _show(emit);
      case <<Base>>Changed():
        _show(emit);
<<cases>>    }
  }

  void _show(Emitter<<<State>>> emit) =>
      emit(<<Base>>Ready(_appearance.snapshot.preferences));

  @override
  Future<void> close() {
    // Not awaited: a cancel future is made in the root zone and never
    // completes under a widget test's fake async (F-0052 trap 1).
    unawaited(_changes?.cancel());
    return super.close();
  }
}
''',
    {...v, 'cases': b.toString()},
  );
}

String _choicesEvent(StModel m, Map<String, String> v) {
  final b = StringBuffer();
  for (final c in m.choices) {
    switch (c) {
      case StChoice.themeMode:
        b.writeln('''
/// A theme mode was chosen.
final class ${v['Base']}SetThemeMode extends ${v['Event']} {
  /// A theme mode was chosen.
  const ${v['Base']}SetThemeMode(this.mode);

  /// The chosen mode.
  final AppearanceThemeMode mode;
}
''');
      case StChoice.density:
        b.writeln('''
/// A density was chosen.
final class ${v['Base']}SetDensity extends ${v['Event']} {
  /// A density was chosen.
  const ${v['Base']}SetDensity(this.density);

  /// The chosen density.
  final AppearanceDensity density;
}
''');
      case StChoice.reduceMotion:
        b.writeln('''
/// Reduce motion was switched on or off.
final class ${v['Base']}SetReduceMotion extends ${v['Event']} {
  /// Reduce motion was switched.
  const ${v['Base']}SetReduceMotion({required this.on});

  /// Whether it is on.
  final bool on;
}
''');
    }
  }
  return tpl(
    r'''
part of '<<stem>>_bloc.dart';

/// What the settings page asks for.
sealed class <<Event>> {
  /// What the settings page asks for.
  const <<Event>>();
}

/// The page opened: show the appearance and follow it.
final class <<Base>>Load extends <<Event>> {
  /// The page opened.
  const <<Base>>Load();
}

/// Internal: the appearance changed (a change, a sync, a session).
final class <<Base>>Changed extends <<Event>> {
  /// The appearance changed.
  const <<Base>>Changed();
}

<<events>>''',
    {...v, 'events': b.toString().trimRight() + '\n'},
  );
}

String _choicesState(Map<String, String> v) => tpl(r'''
part of '<<stem>>_bloc.dart';

/// The settings page's state.
sealed class <<State>> {
  /// The settings page's state.
  const <<State>>();
}

/// Before the page has read the appearance.
final class <<Base>>Loading extends <<State>> {
  /// Before the page has read the appearance.
  const <<Base>>Loading();
}

/// The preferences in use.
final class <<Base>>Ready extends <<State>> {
  /// The preferences in use.
  const <<Base>>Ready(this.preferences);

  /// What the user chose, app-wide.
  final AppearancePreferences preferences;
}
''', v);

String _choicesPage(StModel m, Map<String, String> v) {
  final groups = StringBuffer();
  for (final c in m.choices) {
    switch (c) {
      case StChoice.themeMode || StChoice.density:
        final isTheme = c == StChoice.themeMode;
        final type = c.type;
        final field = isTheme ? 'themeMode' : 'density';
        final event = '${v['Base']}${isTheme ? 'SetThemeMode' : 'SetDensity'}';
        final cases = [
          for (final value in c.options)
            '        $type.$value => l10n.${m.prefixCamel}${c.strings}${pascalCase(value)},',
        ].join('\n');
        groups.writeln('''
        Text(l10n.${m.prefixCamel}${c.strings}Header),
        Wrap(
          spacing: 8,
          children: [
            for (final value in $type.values)
              ChoiceChip(
                key: ValueKey('${m.module}.${c.wire}.\${value.wire}'),
                label: Text(switch (value) {
$cases
                }),
                selected: preferences.$field == value,
                onSelected: (_) => bloc.add($event(value)),
              ),
          ],
        ),''');
      case StChoice.reduceMotion:
        groups.writeln('''
        SwitchListTile.adaptive(
          key: const ValueKey('${m.module}.reduce_motion'),
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.${m.prefixCamel}${c.strings}),
          value: preferences.reduceMotion,
          onChanged: (on) => bloc.add(${v['Base']}SetReduceMotion(on: on)),
        ),''');
    }
  }
  return tpl(
    r'''
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_appearance/mc_appearance.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:<<module>>/src/l10n/<<module>>_l10n.dart';
import 'package:<<module>>/src/presentation/bloc/<<stem>>_bloc.dart';

/// Key of the page's scrolling body, for tests.
const <<body_key>> = ValueKey<String>('<<module>>.body');

/// The settings page: provides the bloc and nothing else (Tide).
class <<Page>> extends StatelessWidget {
  /// The settings page.
  const <<Page>>({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<<<Bloc>>>()..add(const <<Base>>Load()),
    child: const _<<Page>>Content(),
  );
}

class _<<Page>>Content extends StatelessWidget {
  const _<<Page>>Content();

  @override
  Widget build(BuildContext context) {
    final l10n = <<L10n>>.of(context);
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.<<prefixCamel>>Title,
      ),
      body: BlocBuilder<<<Bloc>>, <<State>>>(
        builder: (context, state) => switch (state) {
          <<Base>>Loading() => const McLoading(),
          <<Base>>Ready(:final preferences) => _Choices(preferences: preferences),
        },
      ),
    );
  }
}

class _Choices extends StatelessWidget {
  const _Choices({required this.preferences});

  final AppearancePreferences preferences;

  @override
  Widget build(BuildContext context) {
    final l10n = <<L10n>>.of(context);
    final bloc = context.read<<<Bloc>>>();
    return ListView(
      key: <<body_key>>,
      padding: const EdgeInsets.all(16),
      children: [
<<groups>>      ],
    );
  }
}
''',
    {...v, 'groups': groups.toString()},
  );
}

// --- index -------------------------------------------------------------------

String _indexBloc(StModel m, Map<String, String> v) {
  final cases = [
    for (final r in m.rows)
      '      case ${v['Base']}Open${pascalCase(r.key)}():\n        _navigator.${r.calls}();',
  ].join('\n');
  return tpl(
    r'''
import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:<<module>>/src/navigator/<<module>>_navigator.dart';

part '<<stem>>_event.dart';
part '<<stem>>_state.dart';

/// The settings index's bloc: a tap on a row hands over to the app through
/// the navigator, which only blocs call (plan 01 §4.1).
@injectable
final class <<Bloc>> extends McBloc<<<Event>>, <<State>>> {
  <<Bloc>>(this._navigator, Monitoring monitoring)
    : super(const <<State>>(), monitoring: monitoring) {
    on<<<Event>>>(_onEvent);
  }

  final <<Nav>> _navigator;

  void _onEvent(<<Event>> event, Emitter<<<State>>> emit) {
    switch (event) {
<<cases>>
    }
  }
}
''',
    {...v, 'cases': cases},
  );
}

String _indexEvent(StModel m, Map<String, String> v) {
  final events = [
    for (final r in m.rows)
      '''
/// The `${r.key}` row was tapped.
final class ${v['Base']}Open${pascalCase(r.key)} extends ${v['Event']} {
  /// The `${r.key}` row was tapped.
  const ${v['Base']}Open${pascalCase(r.key)}();
}''',
  ].join('\n\n');
  return tpl(
    r'''
part of '<<stem>>_bloc.dart';

/// What the settings index asks for.
sealed class <<Event>> {
  /// What the settings index asks for.
  const <<Event>>();
}

<<events>>
''',
    {...v, 'events': events},
  );
}

String _indexState(Map<String, String> v) => tpl(r'''
part of '<<stem>>_bloc.dart';

/// The settings index's state: none. The rows are fixed.
final class <<State>> {
  /// The settings index's state.
  const <<State>>();
}
''', v);

String _indexPage(StModel m, Map<String, String> v) {
  final rows = [
    for (final r in m.rows)
      '''
        ListTile(
          key: ValueKey('${m.module}.${r.key}'),
          title: Text(l10n.${m.prefixCamel}Row${pascalCase(r.key)}),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => bloc.add(const ${v['Base']}Open${pascalCase(r.key)}()),
        ),''',
  ].join('\n');
  return tpl(
    r'''
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:<<module>>/src/l10n/<<module>>_l10n.dart';
import 'package:<<module>>/src/presentation/bloc/<<stem>>_bloc.dart';

/// Key of the page's scrolling body, for tests.
const <<body_key>> = ValueKey<String>('<<module>>.body');

/// The settings index: provides the bloc and nothing else (Tide).
class <<Page>> extends StatelessWidget {
  /// The settings index.
  const <<Page>>({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<<<Bloc>>>(),
    child: const _<<Page>>Content(),
  );
}

class _<<Page>>Content extends StatelessWidget {
  const _<<Page>>Content();

  @override
  Widget build(BuildContext context) {
    final l10n = <<L10n>>.of(context);
    final bloc = context.read<<<Bloc>>>();
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.<<prefixCamel>>Title,
      ),
      body: ListView(
        key: <<body_key>>,
        children: [
<<rows>>
        ],
      ),
    );
  }
}
''',
    {...v, 'rows': rows},
  );
}

// --- the env -----------------------------------------------------------------

String _env(StModel m, Map<String, String> v) {
  final calls = _calls(m);
  final signIn = m.hasSignIn;
  final choices = m.kind == StKind.choicesPage;
  final uris = <String>{
    if (signIn) 'dart:async',
    'package:flutter/material.dart',
    'package:mc_test_utils/mc_test_utils.dart',
    'package:mocktail/mocktail.dart',
    'package:${m.module}/${m.module}.dart',
    if (signIn) ...[
      'package:flutter_test/flutter_test.dart',
      'package:mc_api_auth/mc_api_auth.dart',
      'package:mc_di/mc_di.dart',
      'package:mc_fixtures_identity/mc_fixtures_identity.dart',
    ],
    if (choices) ...[
      'package:mc_appearance/mc_appearance.dart',
      'package:mc_di/mc_di.dart',
    ],
  };
  return '${imports(uris)}\n\n${tpl(r'''
/// The app's side of the feature contract, doubled (plan 05 §3.5).
class Mock<<Nav>> extends Mock implements <<Nav>> {}

/// What the running test's navigator mock was asked, and what is waiting for
/// an answer.
class _Calls {
  final Map<String, int> counts = {};
<<pending>>}

final Expando<Mock<<Nav>>> _navigators = Expando('<<module>> navigator');
final Expando<_Calls> _callsOf = Expando('<<module>> calls');

_Calls get _calls => _callsOf[McTestSession.current] ??= _Calls();

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios.
Mock<<Nav>> settingsNavigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

Mock<<Nav>> _newNavigator() {
  final navigator = Mock<<Nav>>();
<<stubs>>  return navigator;
}

/// How many times the feature called the navigator's [method].
int requestsOf(String method) => _calls.counts[method] ?? 0;
<<signin>>
/// The test root, once per test (unless an earlier step such as `I am
/// signed in as` made it).
Future<void> ensureSettingsContainer() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
}

/// The flow as the app builds it, over the session's navigator mock.
Widget settingsFlowUnderTest() => <<Flow>>(navigator: settingsNavigator());
<<appearance>>
// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

/// The key of the page's scrolling body.
const <<body_key>> = ValueKey<String>('<<module>>.body');
<<fixtures>>
/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`),
/// and by the package's other test files in their `setUpAll`.
void bddSetUpAll() {<<setup>>}
''', {
    ...v,
    'Flow': m.flow,
    'pending': signIn ? '  final List<Completer<bool>> pendingSignIns = [];\n' : '',
    'stubs': [
      if (signIn) '''
  when(navigator.requestSignIn).thenAnswer((_) {
    _calls.counts['requestSignIn'] = requestsOf('requestSignIn') + 1;
    final answer = Completer<bool>();
    _calls.pendingSignIns.add(answer);
    return answer.future;
  });
''',
      for (final c in calls) '''
  when(() => navigator.${c}()).thenAnswer((_) {
    _calls.counts['${c}'] = requestsOf('${c}') + 1;
  });
''',
    ].join(),
    'signin': signIn ? '''

/// The sign-ins the feature asked for and nobody answered yet, oldest first.
List<Completer<bool>> pendingSignIns() => _calls.pendingSignIns;

/// How many times the feature asked the app to sign in, in all.
int signInRequests() => requestsOf('requestSignIn');
''' : '',
    'appearance': choices ? '''

/// The app-wide appearance the choices change (the root container's).
AppearanceSettings appearance() => diContainer<AppearanceSettings>();
''' : '',
    'fixtures': signIn ? '''

/// The fixture user with [email].
FixtureUser fixtureUser(String email) =>
    fixtureUsers.firstWhere((u) => u.email == email);

/// Signs [email] in through the real `AuthApi` of the test container
/// (inside `runAsync`: the session saves to a real file, F-0038).
Future<void> signIn(WidgetTester tester, String email) async {
  final user = fixtureUser(email);
  final result = await tester.runAsync(
    () => diContainer<AuthApi>().signIn(
      email: user.email,
      password: user.password,
    ),
  );
  expect(result?.getOrNull()?.id, user.id, reason: '\$email signed in');
}
''' : '',
    'setup': signIn ? '\n  identityFixtureSets.forEach(McFixtureSets.register);\n' : '',
  })}';
}

// --- the page's own steps ----------------------------------------------------------

const _stepHeader =
    "import 'package:flutter/material.dart';\n"
    "import 'package:flutter_test/flutter_test.dart';\n";

/// The steps the skeleton writes for the page itself, by file name.
Map<String, StepBuilder> skeletonStepBuilders(StModel m) {
  final out = <String, StepBuilder>{};
  final env = "import '../util/${m.module}_env.dart';\n";
  if (m.kind == StKind.choicesPage) {
    for (final c in m.choices) {
      if (c.options.isEmpty) continue;
      final words = c.wire.replaceAll('_', ' ');
      out['i_choose_the_${c.wire}'] = (usage) =>
          '''
${_stepHeader}import 'package:mc_test_utils/mc_test_utils.dart';

/// Usage: $usage
///
/// Taps the $words choice labelled [label].
Future<void> iChooseThe${c.pascal}(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(ChoiceChip, label));
  await mcSettle(tester);
}
''';
      out['the_${c.wire}_is'] = (usage) =>
          '''
$_stepHeader
/// Usage: $usage
///
/// The $words choice labelled [label] is the selected one.
Future<void> the${c.pascal}Is(WidgetTester tester, String label) async {
  await tester.pump();
  final chip = tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, label));
  expect(chip.selected, isTrue, reason: 'the "\$label" choice is selected');
}
''';
      out['the_app_uses_the_${c.wire}'] = (usage) =>
          '''
import 'package:flutter_test/flutter_test.dart';

$env
/// Usage: $usage
///
/// The app-wide appearance holds [wire] as its $words (the value the
/// identity contract spells it).
Future<void> theAppUsesThe${c.pascal}(WidgetTester tester, String wire) async {
  expect(appearance().snapshot.preferences.${c.camel}.wire, wire);
}
''';
    }
  } else {
    for (final r in m.rows) {
      // `{1} time` and `{2} times` are two step files.
      for (final unit in ['time', 'times']) {
        final name = stepFileName('${r.phrase} {1} $unit');
        final fn = camelCase(name);
        out[name] = (usage) =>
            '''
import 'package:flutter_test/flutter_test.dart';

$env
/// Usage: $usage
///
/// The feature called the navigator's `${r.calls}` exactly [count] times.
Future<void> $fn(WidgetTester tester, int count) async {
  expect(requestsOf('${r.calls}'), count);
}
''';
      }
    }
  }
  return out;
}

const _archTemplate = r"""
// Conformance of the package's shape (plan 01 §3.3), not a test of feature
// behaviour: R4 (the barrel) and R15 (generators read Flutter-free files).
import 'dart:io';

import 'package:test/test.dart';

/// A path in this package: the test runs in the package's directory (rules_dart
/// >= 0.29, T-0091), under Bazel (`pure_srcs.txt` is a genrule output there)
/// and under `dart test`.
String _path(String rel) => rel;

/// One export directive, in either quote style, with an optional `show`.
final RegExp _export = RegExp(
  r'''export\s+(['"])([^'"]+)\1\s*(show\s+([^;]+))?;''',
  multiLine: true,
);

/// Any export directive at all, to check [_export] understood each one.
final RegExp _anyExport = RegExp(r'^\s*export\b', multiLine: true);

/// A Flutter import or export, in either quote style.
final RegExp _flutter = RegExp(
  r'''(import|export)\s+['"](package:flutter[a-z_]*/|dart:ui)''',
);

void main() {
  test('<<tag>>the barrel exports only the flow and the navigator, each '
      'with show', () {
    final barrel = File(_path('lib/<<module>>.dart')).readAsStringSync();
    final exports = _export.allMatches(barrel).toList();

    expect(exports, isNotEmpty);
    expect(
      exports,
      hasLength(_anyExport.allMatches(barrel).length),
      reason: 'every export directive is one this check understands',
    );
    final shown = <String>{};
    for (final e in exports) {
      expect(
        e.group(3),
        isNotNull,
        reason: '${e.group(2)} exports without show',
      );
      shown.addAll(e.group(4)!.split(',').map((s) => s.trim()));
      expect(e.group(2), startsWith('package:<<module>>/src/'));
    }
    expect(shown, {<<shown>>});
    expect(
      RegExp(r'^library\b', multiLine: true).hasMatch(barrel),
      isFalse,
      reason: 'no library directive',
    );
  });

  test('<<tag>>every file a generator reads imports no Flutter (R15)', () {
    final files = File(_path('test/architecture/pure_srcs.txt'))
        .readAsLinesSync()
        .where((l) => l.trim().isNotEmpty)
        .toList();
    expect(files, isNotEmpty);
    for (final f in files) {
      final source = File(_path(f)).readAsStringSync();
      expect(_flutter.hasMatch(source), isFalse, reason: '$f imports Flutter');
    }
  });

  test('<<tag>>the checks read both quote styles (controls)', () {
    expect(_flutter.hasMatch('import "package:flutter/widgets.dart";'), isTrue);
    expect(_flutter.hasMatch("import 'package:flutter/widgets.dart';"), isTrue);
    expect(_flutter.hasMatch('export "dart:ui";'), isTrue);
    expect(_flutter.hasMatch("import 'package:flutter_bloc/x.dart';"), isTrue);
    expect(_flutter.hasMatch("import 'package:freezed/x.dart';"), isFalse);

    final e = _export.firstMatch('export "package:x/src/a.dart" show A, B;')!;
    expect(e.group(2), 'package:x/src/a.dart');
    expect(e.group(4), 'A, B');
    expect(_export.hasMatch('export "package:x/a.dart\';'), isFalse);
  });
}
""";
