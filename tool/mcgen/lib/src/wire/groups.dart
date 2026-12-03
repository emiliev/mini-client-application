// Wiring groups (plan 01 §3.4, §4.2): which exist, in which order the app
// lists them, and the packages `mcgen wire` generates for the groups whose
// features all come from specs (T-0074).
//
// A generated group is `app/wiring/<group>_wiring/`, every file wire-owned
// except the navigator implementations, which are written once and then
// belong to the engineer (plan 02 section 2.8). A feature of a hand-written
// group cannot be wired yet: its routes, targets and navigators are hand
// code (F-0074 section 4).

import 'dart:io';

import 'package:mcgen/src/core/repo.dart';
import 'package:mcgen/src/core/spec/spec.dart';
import 'package:mcgen/src/emit/feature_dashboard/model.dart';
import 'package:mcgen/src/emit/feature_settings/model.dart';
import 'package:mcgen/src/emit/feature_form_wizard/model.dart';
import 'package:mcgen/src/emit/feature_section_detail/model.dart';
import 'package:mcgen/src/wire/route_spec.dart';
import 'package:mcgen/src/wire/spec_groups.dart';
import 'package:path/path.dart' as p;

/// The marker of a generated group (buildgen reads it).
const wireMarker = '.mcgen/wire.json';

/// The header of every Dart file wire writes (not owned ones).
const wireHeader =
    '// Written by `mcgen wire` from every spec and package (T-0074); never edit\n'
    '// it by hand. Regenerate it: `mcgen wire`.\n\n';

const generatedLocationsPath =
    'app/wiring/app_core/lib/src/locations/generated_locations.dart';

/// `directives_ordering`: one section's directives, sorted by their URI.
List<String> sortedDirectives(List<String> lines) =>
    [...lines]..sort((a, b) => a.split("'")[1].compareTo(b.split("'")[1]));

/// [dart] with every run of consecutive `package:` imports (and of
/// exports) sorted by URI, as `directives_ordering` wants.
String sortDirectiveRuns(String dart) {
  final lines = dart.split('\n');
  final out = <String>[];
  var run = <String>[];
  String? kind;
  void flush() {
    out.addAll(run..sort((a, b) => a.split("'")[1].compareTo(b.split("'")[1])));
    run = [];
    kind = null;
  }

  for (final l in lines) {
    final k = l.startsWith("import 'package:")
        ? 'import'
        : l.startsWith("export 'package:")
        ? 'export'
        : null;
    if (k != null && (kind == null || kind == k)) {
      kind = k;
      run.add(l);
      continue;
    }
    flush();
    if (k != null) {
      kind = k;
      run.add(l);
    } else {
      out.add(l);
    }
  }
  flush();
  return out.join('\n');
}

String pascal(String snake) => [
  for (final x in snake.split('_'))
    if (x.isNotEmpty) '${x[0].toUpperCase()}${x.substring(1)}',
].join();

String camel(String snake) {
  final s = pascal(snake);
  return '${s[0].toLowerCase()}${s.substring(1)}';
}

/// The archetypes whose flows wire can route, and how each one's flow is
/// built: list-detail takes only its navigator, search an optional query
/// (`?q=`), section-detail a required id (`/:id`).
const routedArchetypes = {
  'dashboard',
  'form_wizard',
  'list_detail',
  'search',
  'section_detail',
  // T-0087: a settings page is a plain route, built from its navigator
  // alone, as a dashboard is (T-0079).
  'settings',
};

/// An argument of a generated group's `RouteTargetsImpl` beyond the
/// navigators, and what its DI initializer passes for it.
typedef ImplField = ({String type, String name, String resolve});

/// A flow wire routes: one generated feature.
class WiredFlow {
  WiredFlow(this.spec) {
    switch (spec.archetype) {
      case 'section_detail':
        final m = ScModel.parse(spec);
        _flow = m.flow;
        _idArg = m.idArg;
        _idType = m.itemIdType;
        _idIsInt = m.ids.first.type == 'int';
      case 'form_wizard':
        // A result route (plan 01 §4.3): the wizard's typed id result, as
        // its `String` value at the app level (features never share types).
        final m = FwModel.parse(spec);
        _flow = m.flow;
        final skeleton = m.skeleton;
        if (skeleton == null ||
            m.resultType != '${skeleton.resultName}?' ||
            m.flowArgs.any((a) => a.isRequired)) {
          unroutable =
              'a form_wizard flow is routed when it is a skeleton whose '
              'result is its own id and whose arguments are optional';
        }
        result = 'String';
        resultId = skeleton?.resultName;
      case 'dashboard':
        final m = DbModel.parse(spec);
        _flow = m.flow;
        if (m.hasClock) {
          implFields = [
            (
              type: 'DateTime Function()',
              name: '${target}Clock',
              resolve: 'DateTime.now',
            ),
          ];
        }
      case 'settings':
        _flow = StModel.parse(spec).flow;
      default:
        _flow = '${pascal(spec.module)}Flow';
    }
  }

  /// Why wire cannot route this flow after all, or null.
  String? unroutable;

  /// The app-level type the route ends with (a result route), or null.
  String? result;

  /// The feature's own result type (an id over a `String`).
  String? resultId;

  /// The flow's constructor arguments the group passes besides its
  /// navigator (a dashboard's clock).
  List<ImplField> implFields = const [];

  final ModuleSpec spec;
  late final String _flow;
  String? _idArg;
  String? _idType;

  /// The id type a section-detail flow opens by (`TeamId`), else null.
  String? get idType => spec.archetype == 'section_detail' ? _idType : null;
  bool _idIsInt = true;

  String get module => spec.module;
  String get flow => _flow;
  String get route => '${pascal(module)}Route';
  String get navigator => spec.navigator!.name;
  String get target => camel(module);
  String get prefix => module;

  /// A flow that needs a session is routed under the guard's `/me/**`
  /// (F-0066), so a signed-out user signs in before it opens: a
  /// form-wizard skeleton ends at once, with no result, without one.
  bool get needsSession => spec.archetype == 'form_wizard';

  String get base =>
      '${needsSession ? '/me' : ''}/${module.replaceAll('_', '-')}';

  bool get hasId => _idArg != null;
  bool get hasQuery => spec.archetype == 'search';
  String get idDart => _idIsInt ? 'int' : 'String';

  /// The route's path template.
  String get path => hasId ? '$base/:id' : base;

  /// The typed route's constructor parameters and fields.
  String get routeParams =>
      hasId ? '{required this.id}' : (hasQuery ? '{this.q}' : '');
  List<String> get routeFields => [
    if (hasId) '  final $idDart id;',
    if (hasQuery) '  final String? q;',
  ];

  /// The `RouteTargets` member's signature, and the route's call of it.
  String get targetSig => result != null
      ? '$target({required ValueChanged<$result?> onComplete})'
      : hasId
      ? '$target($idDart id)'
      : (hasQuery ? '$target({String? query})' : '$target()');
  String get targetCall => result != null
      ? '$target(onComplete: complete)'
      : hasId
      ? '$target(id)'
      : (hasQuery ? '$target(query: q)' : '$target()');

  /// The flow's arguments beyond the navigator.
  String get flowArgs => [
    if (hasId) ', $_idArg: $prefix.$_idType(id)',
    if (hasQuery) ', initialQuery: query',
    for (final f in implFields)
      ', ${f.name.replaceFirst(target, '').toLowerCase()}: _${f.name}',
    if (result != null) ', onComplete: (result) => onComplete(result?.value)',
  ].join();

  /// The id the catalogue opens: the first `I open <item> {id}` of the
  /// spec's scenarios, else 1.
  String get sampleId {
    for (final f in spec.bdd) {
      for (final sc in f.scenarios) {
        for (final step in sc.steps) {
          final m = RegExp(r'I open [a-z ]+ \{([^}]+)\}').firstMatch(step);
          if (m != null) {
            final v = m.group(1)!.replaceAll("'", '');
            if (!_idIsInt || int.tryParse(v) != null) return v;
          }
        }
      }
    }
    return '1';
  }

  String get _sampleDart => _idIsInt ? sampleId : "'$sampleId'";

  /// The `GeneratedLocations` member.
  String get locationMember => hasId
      ? (_idIsInt
            ? "static String $target(int id) => '$base/\$id';"
            : "static String $target(String id) => '$base/\${Uri.encodeComponent(id)}';")
      : hasQuery
      ? "static String $target([String? query]) => Uri(path: '$base', "
            "queryParameters: query == null ? null : {'q': query}).toString();"
      : "static const String $target = '$base';";

  /// `GeneratedLocations` calls paired with the typed routes they equal.
  List<(String, String)> get driftRows => hasId
      ? [
          (
            'GeneratedLocations.$target($_sampleDart)',
            'const $route(id: $_sampleDart).location',
          ),
        ]
      : hasQuery
      ? [
          ('GeneratedLocations.$target()', 'const $route().location'),
          (
            "GeneratedLocations.$target('a & b')",
            "const $route(q: 'a & b').location",
          ),
        ]
      : [('GeneratedLocations.$target', 'const $route().location')];

  /// The location the catalogue pushes.
  String get catalogueLocation => hasId
      ? '$base/${_idIsInt ? sampleId : Uri.encodeComponent(sampleId)}'
      : base;
}

/// A flow wire leaves out of the app, and why (it is listed, not opened).
class UnwiredFlow {
  const UnwiredFlow(this.module, this.reason);

  final String module;
  final String reason;
}

/// One wiring group.
class WiringGroup {
  WiringGroup(
    this.name, {
    this.flows = const [],
    required this.generated,
    this.spec,
  });

  /// The group's route spec (a group the app had by hand, T-0079), or null.
  final GroupRouteSpec? spec;

  /// Dart files whose prose wire carries over from the file on disk.
  final Set<String> carry = {};

  final String name;
  final List<WiredFlow> flows;

  /// Whether wire generates its package (else it is hand-written).
  final bool generated;

  String get package => '${name}_wiring';
  String get dir => 'app/wiring/$package';
  String get pascalName => pascal(name);
  String get routesGetter => '${camel(name)}Routes';
  String get initializer => '${pascalName}WiringDIInitializer';

  /// Root-relative path -> content (Dart unformatted). Generated groups only.
  final Map<String, String> files = {};

  /// Root-relative paths written once (navigator implementations).
  final Set<String> owned = {};
}

class GroupPlan {
  GroupPlan(this.all, {this.unwired = const [], this.warnings = const []});

  /// Every group, in the app's order.
  final List<WiringGroup> all;

  /// Flows wire could not route: the catalogue lists them as not wired.
  final List<UnwiredFlow> unwired;

  /// What wire tells the user without failing.
  final List<String> warnings;

  Iterable<WiringGroup> get generated => all.where((g) => g.generated);
  Iterable<WiredFlow> get flows => [for (final g in generated) ...g.flows];
}

/// The groups under [root]: the hand-written `app/wiring/*_wiring` packages
/// and one generated group per domain of the specs wire routes. [order] is
/// `tool/mcgen/mcgen.yaml`'s `wire.groups`; [domains] maps a feature domain
/// (`feature/<domain>/`) to its group when the names differ.
GroupPlan planGroups(
  String root,
  RepoIndex index,
  List<ModuleSpec> specs, {
  List<String> order = const [],
  Map<String, String> domains = const {},
  Set<String> locations = const {},
}) {
  // A group with a route spec (`routes.yaml`, T-0079) is wire's: its own
  // routes come from the spec, its domain's generated flows join it.
  final hand = <String>{};
  final routeSpecs = <String, GroupRouteSpec>{};
  for (final pkg in index.packages) {
    final m = RegExp(r'^app/wiring/([a-z0-9_]+)_wiring$').firstMatch(pkg.dir);
    if (m == null) continue;
    final spec = GroupRouteSpec.read(root, pkg.dir);
    if (spec != null) {
      routeSpecs[m.group(1)!] = spec;
    } else if (!File(p.join(root, pkg.dir, wireMarker)).existsSync()) {
      hand.add(m.group(1)!);
    }
  }
  final flows = <String, List<WiredFlow>>{};
  final unwired = <UnwiredFlow>[];
  final warnings = <String>[];
  void leaveOut(ModuleSpec s, String reason) {
    unwired.add(UnwiredFlow(s.module, reason));
    warnings.add('${s.file}: not wired: $reason');
  }

  for (final s in specs) {
    // An exemplar's glue is hand-written; every other feature spec is
    // wire's, ejected ones too while their package exists (an ejected
    // module keeps its route: only its own files stop being generated).
    if (s.tier != Tier.feature || s.exemplar) continue;
    if (s.ownership == Ownership.ejected &&
        !File(p.join(root, s.moduleDir, 'pubspec.yaml')).existsSync()) {
      leaveOut(s, 'ejected, and its package does not exist');
      continue;
    }
    if (!routedArchetypes.contains(s.archetype)) {
      leaveOut(
        s,
        'wire cannot route a "${s.archetype}" flow yet (it routes '
        '${(routedArchetypes.toList()..sort()).join(', ')}; F-0074 section 4)',
      );
      continue;
    }
    if (s.navigator == null) {
      leaveOut(s, 'a flow wire routes needs a navigator');
      continue;
    }
    final parts = s.moduleDir.split('/');
    final domain = parts.length > 2 ? parts[1] : s.module;
    final group = domains[domain] ?? domain;
    if (hand.contains(group)) {
      leaveOut(
        s,
        'its group "$group" is hand-written (app/wiring/${group}_wiring); '
        'wire cannot add a generated flow to it yet (F-0074 section 4)',
      );
      continue;
    }
    final flow = WiredFlow(s);
    if (flow.unroutable case final why?) {
      leaveOut(s, why);
      continue;
    }
    (flows[group] ??= []).add(flow);
  }
  final names = {...hand, ...routeSpecs.keys, ...flows.keys};
  final ordered = [
    for (final g in order)
      if (names.contains(g)) g,
    ...(names.difference(order.toSet()).toList()..sort()),
  ];
  final groups = [
    for (final g in ordered)
      WiringGroup(
        g,
        flows: (flows[g] ?? [])..sort((a, b) => a.module.compareTo(b.module)),
        generated: !hand.contains(g),
        spec: routeSpecs[g],
      ),
  ];
  final targets = intentTargets([for (final g in groups) ...g.flows]);
  for (final g in groups.where((g) => g.generated)) {
    final spec = g.spec;
    if (spec == null) {
      _emitGroup(root, g, locations, targets);
    } else {
      g.files.addAll(emitSpecGroup(g, spec));
      g.carry.addAll(g.files.keys);
      if (g.flows.isNotEmpty) {
        emitFlowExtras(
          g,
          locations,
          intents: targets,
          testFile: 'generated_routes_test.dart',
          routesGetter: '${camel(g.name)}GeneratedRoutes',
          routesImport:
              "import 'package:${g.package}/src/routes/${g.name}_generated_routes.dart';",
          targetsType: '${g.pascalName}GeneratedRouteTargets',
        );
      }
    }
    for (final e in g.files.entries.toList()) {
      if (e.key.endsWith('.dart')) g.files[e.key] = sortDirectiveRuns(e.value);
    }
  }
  unwired.sort((a, b) => a.module.compareTo(b.module));
  return GroupPlan(groups, unwired: unwired, warnings: warnings);
}

/// The name of the `AppLocations` method an intent opens, when there is one
/// with a single `int` parameter (`openComic(ComicId)` -> `comic`).
String? _locationFor(String intent, Set<String> locations) {
  if (!intent.startsWith('open') || intent.length < 5) return null;
  final noun = '${intent[4].toLowerCase()}${intent.substring(5)}';
  return locations.contains(noun) ? noun : null;
}

/// The `AppLocations` methods that take one `int` id, from app_core's source.
Set<String> appLocationIdMethods(String root) {
  final f = File(
    p.join(root, 'app/wiring/app_core/lib/src/locations/app_locations.dart'),
  );
  if (!f.existsSync()) return const {};
  return {
    for (final m in RegExp(
      r'static String (\w+)\(int id\)',
    ).allMatches(f.readAsStringSync()))
      m.group(1)!,
  };
}

void _emitGroup(
  String root,
  WiringGroup g,
  Set<String> locations,
  Map<String, String> targets,
) {
  final pkg = g.package;
  final dir = g.dir;
  final flows = g.flows;
  String imp(WiredFlow f) =>
      "import 'package:${f.module}/${f.module}.dart' as ${f.prefix};";

  g.files['$dir/pubspec.yaml'] = [
    '# Written by `mcgen wire` (T-0074): the ${g.name} group\'s app layer, generated',
    '# from its features\' specs. Never edit it by hand.',
    'name: $pkg',
    'version: 0.1.0',
    'publish_to: none',
    'resolution: workspace',
    '',
    'environment:',
    '  sdk: ^3.13.0',
    '  flutter: ^3.47.7',
    '',
    'dependencies:',
    ...([
      '  app_core: any',
      for (final f in flows) '  ${f.module}: any',
      '  flutter:\n    sdk: flutter',
      '  get_it: ^8.0.0',
      '  go_router: 17.5.0',
      '  injectable: 3.0.0',
      '  mc_di: any',
      if (groupNeedsSession(g)) '  mc_session: any',
    ]..sort()),
    '',
    'dev_dependencies:',
    '  flutter_test:',
    '    sdk: flutter',
    '  mc_analysis: any',
    '',
  ].join('\n');

  // The barrel.
  g.files['$dir/lib/$pkg.dart'] = [
    wireHeader.trimRight(),
    '',
    '// The ${g.name} group\'s app layer (plan 01 §3.4): typed routes, navigator',
    '// implementations and the DI initializer. Features never see any of it.',
    "import 'package:go_router/go_router.dart';",
    "import 'package:$pkg/src/routes/${g.name}_routes.dart';",
    '',
    ...sortedDirectives([
      "export 'package:$pkg/src/di/${pkg}_di_initializer.dart' show ${g.initializer};",
      "export 'package:$pkg/src/routes/${g.name}_routes.dart' show ${[for (final f in flows) f.route].join(', ')};",
      "export 'package:$pkg/src/routes/route_targets.dart' show ${g.pascalName}RouteTargets;",
    ]),
    '',
    '/// The ${g.name} group\'s routes.',
    'List<RouteBase> get ${g.routesGetter} => <RouteBase>[...${camel(g.name)}TypedRoutes];',
    '',
  ].join('\n');

  // The typed routes: they import only the route targets (R15).
  g.files['$dir/lib/src/routes/${g.name}_routes.dart'] = [
    wireHeader.trimRight(),
    '',
    // A result route is built in app_core's FlowResultRoute (plan 01 §4.3).
    if (flows.any((f) => f.result != null))
      "import 'package:app_core/app_core.dart';",
    "import 'package:flutter/widgets.dart';",
    "import 'package:go_router/go_router.dart';",
    "import 'package:mc_di/mc_di.dart';",
    "import 'package:$pkg/src/routes/route_targets.dart';",
    '',
    "part '${g.name}_routes.g.dart';",
    '',
    '/// The ${g.name} group\'s typed routes (generated `\$appRoutes`). Each is',
    '/// absolute; the app nests them under home (`nestUnderHome`, F-0049).',
    'List<RouteBase> get ${camel(g.name)}TypedRoutes => \$appRoutes;',
    for (final f in flows) ...[
      '',
      '/// `${f.path}`: ${f.module}\'s flow. Its name is the screen analytics',
      '/// tracks (T-0053).',
      "@TypedGoRoute<${f.route}>(path: '${f.path}', name: '${f.module}')",
      'class ${f.route} extends GoRouteData with \$${f.route} {',
      '  const ${f.route}(${f.routeParams});',
      if (f.routeFields.isNotEmpty) '',
      ...f.routeFields,
      '',
      '  @override',
      '  Widget build(BuildContext context, GoRouterState state) =>',
      if (f.result == null)
        '      diContainer<${g.pascalName}RouteTargets>().${f.targetCall};'
      else
        '      FlowResultRoute<${f.result}>(extra: state.extra, builder: (complete) => '
            'diContainer<${g.pascalName}RouteTargets>().${f.targetCall});',
      '}',
    ],
    '',
  ].join('\n');

  final results = flows.any((f) => f.result != null);
  g.files['$dir/lib/src/routes/route_targets.dart'] = [
    wireHeader.trimRight(),
    '',
    if (results) "import 'package:flutter/foundation.dart';",
    for (final f in flows) imp(f),
    '',
    '/// What the typed routes build (R15): each member returns a feature\'s `*Flow`.',
    '/// `${g.pascalName}RouteTargetsImpl` (unannotated) supplies the navigators.',
    'abstract interface class ${g.pascalName}RouteTargets {',
    for (final f in flows) ...[
      '  /// ${f.module}: `${f.path}`.',
      '  ${f.prefix}.${f.flow} ${f.targetSig};',
    ],
    '}',
    '',
  ].join('\n');

  g.files['$dir/lib/src/routes/route_targets_impl.dart'] = [
    wireHeader.trimRight(),
    '',
    ...sortedDirectives([
      if (results) "import 'package:flutter/foundation.dart';",
      "import 'package:$pkg/src/routes/route_targets.dart';",
      for (final f in flows) imp(f),
    ]),
    '',
    '/// Builds each route\'s flow from the feature barrels (R15: unannotated, so',
    '/// no generator reads it).',
    'class ${g.pascalName}RouteTargetsImpl implements ${g.pascalName}RouteTargets {',
    '  const ${g.pascalName}RouteTargetsImpl({',
    for (final f in flows) ...[
      '    required ${f.prefix}.${f.navigator} ${f.target},',
      for (final x in f.implFields) '    required ${x.type} ${x.name},',
    ],
    '  }) : ${[
      for (final f in flows) ...['_${f.target} = ${f.target}', for (final x in f.implFields) '_${x.name} = ${x.name}'],
    ].join(', ')};',
    '',
    for (final f in flows) ...[
      '  final ${f.prefix}.${f.navigator} _${f.target};',
      for (final x in f.implFields) '  final ${x.type} _${x.name};',
    ],
    for (final f in flows) ...[
      '',
      '  @override',
      '  ${f.prefix}.${f.flow} ${f.targetSig} =>',
      '      ${f.prefix}.${f.flow}(navigator: _${f.target}${f.flowArgs});',
    ],
    '}',
    '',
  ].join('\n');

  g.files['$dir/lib/src/di/di_initializer.dart'] = [
    wireHeader.trimRight(),
    '',
    "import 'dart:async';",
    '',
    "import 'package:get_it/get_it.dart';",
    "import 'package:injectable/injectable.dart';",
    "import 'package:mc_di/mc_di.dart';",
    "import 'package:$pkg/src/di/di_initializer.config.dart';",
    '',
    '/// Registers the ${g.name} group\'s navigator implementations (injectable).',
    'class ${g.pascalName}NavigatorsDIInitializer extends McDIInitializer {',
    '  const ${g.pascalName}NavigatorsDIInitializer() : super(_init);',
    '}',
    '',
    '@InjectableInit()',
    'FutureOr<GetIt> _init(GetIt getIt, String? environment) =>',
    '    getIt.init(environment: environment);',
    '',
  ].join('\n');

  g.files['$dir/lib/src/di/${pkg}_di_initializer.dart'] = [
    wireHeader.trimRight(),
    '',
    "import 'dart:async';",
    '',
    ...sortedDirectives([
      "import 'package:get_it/get_it.dart';",
      "import 'package:mc_di/mc_di.dart';",
      "import 'package:$pkg/src/di/di_initializer.dart';",
      "import 'package:$pkg/src/routes/route_targets.dart';",
      "import 'package:$pkg/src/routes/route_targets_impl.dart';",
      for (final f in flows) imp(f),
    ]),
    '',
    '/// The ${g.name} group\'s root registrations: the navigator implementations',
    '/// (injectable) and the route targets the typed routes resolve (R15).',
    '/// Needs a `GoRouter` in the root container (`RouterDIInitializer`) by the',
    '/// time a navigator is first used.',
    'class ${g.initializer} extends McDIInitializer {',
    '  const ${g.initializer}() : super(_init);',
    '',
    '  static FutureOr<void> _init(GetIt getIt, String? environment) async {',
    '    await const ${g.pascalName}NavigatorsDIInitializer().init(getIt);',
    '    getIt.registerLazySingleton<${g.pascalName}RouteTargets>(',
    '      () => ${g.pascalName}RouteTargetsImpl(',
    for (final f in flows) ...[
      '        ${f.target}: getIt<${f.prefix}.${f.navigator}>(),',
      for (final x in f.implFields) '        ${x.name}: ${x.resolve},',
    ],
    '      ),',
    '    );',
    '  }',
    '}',
    '',
  ].join('\n');

  emitFlowExtras(
    g,
    locations,
    intents: targets,
    testFile: 'routes_test.dart',
    routesGetter: g.routesGetter,
  );
}

/// The navigator skeletons (written once, then owned) and the drift test of
/// [g]'s generated flows: a generated group's `test/routes_test.dart`, a
/// spec-driven group's `test/generated_routes_test.dart` (T-0079).
/// T-0087: where a generated navigator's `open<X>(<X>Id)` goes, by id type:
/// the location of a routed section-detail flow that opens by that id (a
/// `*_details` module first, else the first by name), as a Dart expression
/// over `id.value`. Mass-generated navigators are not filled in by hand, so
/// their skeleton has to be a working default.
Map<String, String> intentTargets(List<WiredFlow> flows) {
  final byId = <String, List<WiredFlow>>{};
  for (final f in flows) {
    final id = f.idType;
    if (id == null || f.idDart != 'int') continue;
    byId.putIfAbsent(id, () => []).add(f);
  }
  return {
    for (final e in byId.entries)
      e.key:
          'GeneratedLocations.${(e.value..sort((a, b) {
            final ad = a.module.endsWith('_details') ? 0 : 1;
            final bd = b.module.endsWith('_details') ? 0 : 1;
            return ad != bd ? ad - bd : a.module.compareTo(b.module);
          })).first.target}(id.value)',
  };
}

/// Whether a generated navigator of [g] signs in (`requestSignIn`), so the
/// group depends on `mc_session` (T-0087).
bool groupNeedsSession(WiringGroup g) => g.flows.any(
  (f) => f.spec.navigator!.outbound.any((o) => o.name == 'requestSignIn'),
);

/// The `SignInPurpose` a generated navigator's `requestSignIn` names.
String _signInPurpose(WiredFlow f) => switch (f.spec.archetype) {
  'section_detail' => 'SignInPurpose.favourites',
  'settings' => 'SignInPurpose.appearanceSync',
  _ => 'null',
};

/// How a generated navigator's intent [name] with [args] navigates, and the
/// expression a test expects the router to be at afterwards. Never an empty
/// body and never a throw (T-0087): a target, else `AppLocations`, else the
/// placeholder labelled with the intent.
({String push, String expect}) intentRoute(
  String name,
  List<String> args,
  Map<String, String> targets,
  Set<String> locations,
) {
  final idArg = args.length == 1 && args.single.endsWith('Id');
  final value = idArg ? 'id.value' : (args.length == 1 ? 'id' : '0');
  String? location;
  if (idArg && targets.containsKey(args.single)) {
    location = targets[args.single];
  } else if (args.length == 1) {
    final loc = _locationFor(name, locations);
    if (loc != null) location = 'AppLocations.$loc($value)';
  }
  final placeholderId = idArg ? 'id.value' : '0';
  location ??= "AppLocations.placeholder($placeholderId, label: '$name')";
  return (push: location, expect: location);
}

void emitFlowExtras(
  WiringGroup g,
  Set<String> locations, {
  Map<String, String> intents = const {},
  required String testFile,
  required String routesGetter,
  String? routesImport,
  String? targetsType,
}) {
  final targets = targetsType ?? '${g.pascalName}RouteTargets';
  final pkg = g.package;
  final dir = g.dir;
  final flows = g.flows;
  String imp(WiredFlow f) =>
      "import 'package:${f.module}/${f.module}.dart' as ${f.prefix};";

  for (final f in flows) {
    final rel = '$dir/lib/src/navigators/${f.module}_navigator_impl.dart';
    g.owned.add(rel);
    final methods = <String>[];
    var async = false;
    var session = false;
    for (final o in f.spec.navigator!.outbound) {
      final args = [
        for (final (i, a) in o.args.indexed)
          '$a ${o.args.length == 1 ? 'id' : 'arg$i'}',
      ];
      // Archetypes write an async intent's type in full (`-> Future<bool>`)
      // or as its value (`-> bool`): the skeleton overrides it either way.
      final ret = switch (o.returns) {
        null => 'void',
        final r when r.name == 'Future' || r.name == 'FutureOr' => '$r',
        final r => 'Future<$r>',
      };
      final returnsBool = ret == 'Future<bool>' || ret == 'FutureOr<bool>';
      methods.add('');
      methods.add('  @override');
      if (o.name == 'requestSignIn' && returnsBool && o.args.isEmpty) {
        // The app's sign-in, as the hand-written navigators do (T-0066).
        session = true;
        methods.addAll([
          '  $ret ${o.name}() => requestAppSignIn(',
          '    routerRef: routerRef,',
          '    session: _session,',
          '    purpose: ${_signInPurpose(f)},',
          '  );',
        ]);
      } else if (o.returns == null || returnsBool) {
        async = true;
        final route = intentRoute(o.name, o.args, intents, locations);
        methods.addAll([
          if (o.returns == null)
            '  $ret ${o.name}(${args.join(', ')}) {'
          else
            '  $ret ${o.name}(${args.join(', ')}) async {',
          '    unawaited(routerRef.router.push(${route.push}));',
          if (returnsBool) '    return false;',
          '  }',
        ]);
      } else {
        methods.addAll([
          '  $ret ${o.name}(${args.join(', ')}) =>',
          "      throw UnimplementedError('${f.navigator}.${o.name}: map it here');",
        ]);
      }
    }
    g.files[rel] = [
      '// Written once by `mcgen wire` (T-0074); from then on this file is yours',
      '// (plan 02 section 2.8): map each intent of the feature to a location.',
      '',
      if (async) "import 'dart:async';",
      if (async) '',
      "import 'package:app_core/app_core.dart';",
      "import 'package:${f.module}/${f.module}.dart';",
      "import 'package:injectable/injectable.dart';",
      if (session) "import 'package:mc_session/mc_session.dart';",
      '',
      '/// ${f.module}\'s way out of the feature: its intents become routes. It',
      '/// asks [routerRef] for the live router at each call. An intent with no',
      '/// target yet opens the placeholder, labelled with its name (T-0087).',
      '@LazySingleton(as: ${f.navigator})',
      'class ${f.navigator}Impl implements ${f.navigator} {',
      if (session)
        '  ${f.navigator}Impl(this.routerRef, this._session);'
      else
        '  ${f.navigator}Impl(this.routerRef);',
      '',
      '  final RouterRef routerRef;',
      if (session) '  final SessionReader _session;',
      ...methods,
      '}',
      '',
    ].join('\n');
  }

  final resultFlows = [
    for (final f in flows)
      if (f.result != null) f,
  ];
  // T-0087-AC4: every intent of every generated navigator navigates.
  final intentFlows = [
    for (final f in flows)
      if (f.spec.navigator!.outbound.isNotEmpty) f,
  ];
  final signIn = intentFlows.any(
    (f) => f.spec.navigator!.outbound.any((o) => o.name == 'requestSignIn'),
  );
  final intentTests = <String>[
    for (final f in intentFlows) ..._intentTest(f, pkg, intents, locations),
  ];
  g.files['$dir/test/$testFile'] = [
    wireHeader.trimRight(),
    '',
    // `unawaited` only for a sign-in or a value-returning intent (wave 3:
    // a group of plain `open*` intents has no use for dart:async).
    if (intentFlows.any(
      (f) => f.spec.navigator!.outbound.any(
        (o) => o.name == 'requestSignIn' || o.returns != null,
      ),
    )) ...[
      "import 'dart:async';",
      '',
    ],
    "import 'package:app_core/app_core.dart';",
    if (resultFlows.isNotEmpty || intentFlows.isNotEmpty)
      "import 'package:flutter/material.dart';",
    "import 'package:flutter_test/flutter_test.dart';",
    // The barrel: the generated group's routes, and the targets a result
    // flow's test fakes.
    if (routesImport == null || resultFlows.isNotEmpty)
      "import 'package:$pkg/$pkg.dart';",
    // A route-spec group's barrel exports its generated routes' getter too,
    // so with the barrel imported the routes library is unnecessary_import
    // (T-0087, F-0087 section 3.11).
    if (resultFlows.isEmpty) ?routesImport,
    "import 'package:go_router/go_router.dart';",
    if (resultFlows.isNotEmpty) "import 'package:mc_di/mc_di.dart';",
    // A feature's barrel only where the test names its types: a result
    // flow's fakes, or an intent's id argument.
    for (final f in {
      ...resultFlows,
      for (final f in intentFlows)
        if (f.spec.navigator!.outbound.any((o) => o.args.isNotEmpty)) f,
    })
      imp(f),
    for (final f in intentFlows)
      "import 'package:$pkg/src/navigators/${f.module}_navigator_impl.dart';",
    if (signIn) "import 'package:mc_session/mc_session.dart';",
    '',
    for (final f in resultFlows) ...[
      '/// Stands in for ${f.module}\'s flow: one tap completes it.',
      'class _Fake${pascal(f.module)} extends ${f.prefix}.${f.flow} {',
      '  const _Fake${pascal(f.module)}({required super.navigator, required super.onComplete});',
      '',
      '  @override',
      '  Widget build(BuildContext context) => TextButton(',
      "    onPressed: () => onComplete(const ${f.prefix}.${f.resultId}('result-${f.module}')),",
      "    child: const Text('complete ${f.module}'),",
      '  );',
      '}',
      '',
      'class _Nav${pascal(f.module)} implements ${f.prefix}.${f.navigator} {',
      '  @override',
      '  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);',
      '}',
      '',
    ],
    if (resultFlows.isNotEmpty) ...[
      '/// The group\'s targets with each result flow faked; nothing else is built.',
      'class _Targets implements $targets {',
      for (final f in resultFlows) ...[
        '  @override',
        '  ${f.prefix}.${f.flow} ${f.targetSig} =>',
        '      _Fake${pascal(f.module)}(navigator: _Nav${pascal(f.module)}(), onComplete: (r) => onComplete(r?.value));',
        '',
      ],
      '  @override',
      '  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);',
      '}',
      '',
    ],
    if (signIn) ...[
      '/// Nobody is signed in: `requestSignIn` opens the sign-in screen.',
      'class _SignedOut implements SessionReader {',
      '  @override',
      '  bool get isSignedIn => false;',
      '',
      '  @override',
      '  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);',
      '}',
      '',
    ],
    'void main() {',
    for (final f in resultFlows) ...[
      "  testWidgets('the ${f.module} route returns its flow\\'s result to the caller (GeneratedFlows)', (tester) async {",
      '    await resetDIContainer();',
      '    addTearDown(resetDIContainer);',
      '    await initializeDIContainer([',
      '      McDIInitializer((getIt, _) => getIt.registerSingleton<$targets>(_Targets())),',
      '    ]);',
      '    final router = GoRouter(',
      "      routes: [GoRoute(path: '/', builder: (context, state) => const SizedBox()), ...$routesGetter],",
      '    );',
      '    addTearDown(router.dispose);',
      '    await tester.pumpWidget(MaterialApp.router(routerConfig: router));',
      '    final result = GeneratedFlows.${f.target}(router);',
      '    await tester.pumpAndSettle();',
      "    await tester.tap(find.text('complete ${f.module}'));",
      '    await tester.pumpAndSettle();',
      "    expect(await result, 'result-${f.module}');",
      "    expect(router.state.uri.path, '/', reason: 'the route popped itself');",
      '  });',
      '',
    ],
    ...intentTests,
    "  test('every GeneratedLocations entry of the ${g.name} group equals its typed route', () {",
    for (final f in flows)
      for (final (loc, route) in f.driftRows) '    expect($loc, $route);',
    '  });',
    '',
    "  test('every route of the ${g.name} group is named and absolute', () {",
    '    final routes = $routesGetter.whereType<GoRoute>().toList();',
    '    expect(routes.map((r) => r.name).toList(), [',
    for (final f in flows) "      '${f.module}',",
    '    ]);',
    "    expect(routes.every((r) => r.path.startsWith('/')), isTrue);",
    '  });',
    '}',
    '',
  ].join('\n');
}

/// `app_core`'s `GeneratedLocations`: one location per generated flow.
String generatedLocations(GroupPlan plan) => [
  wireHeader.trimRight(),
  '',
  if (plan.flows.any((f) => f.result != null)) ...[
    "import 'package:app_core/src/router/flow_results.dart';",
    "import 'package:go_router/go_router.dart';",
    '',
  ],
  '/// Typed locations of the flows `mcgen wire` generated (plan 01 §4.2,',
  '/// T-0074), for navigation across groups and for the catalogue. Each equals',
  '/// its typed route\'s `location`, which the generated group\'s',
  '/// `test/routes_test.dart` checks. The hand-written groups\' locations are',
  '/// `AppLocations`.',
  'abstract final class GeneratedLocations {',
  for (final g in plan.generated)
    for (final f in g.flows) ...[
      '  /// ${f.module}\'s flow, in ${g.package}.',
      '  ${f.locationMember}',
      '',
    ],
  '}',
  if (plan.flows.any((f) => f.result != null)) ...[
    '',
    '/// The generated result routes (plan 01 §4.3), each pushed and awaited as',
    '/// the hand-written groups\' `AppFlows` helpers are (T-0079).',
    'abstract final class GeneratedFlows {',
    for (final f in plan.flows)
      if (f.result != null) ...[
        '  /// Opens ${f.module}\'s flow and waits for its result (null when it',
        '  /// ended without one).',
        '  static Future<${f.result}?> ${f.target}(GoRouter router) =>',
        '      AppFlows.open<${f.result}>(router, GeneratedLocations.${f.target});',
        '',
      ],
    '}',
  ],
  '',
].join('\n').replaceAll('\n\n}', '\n}');

/// T-0087-AC4: a widget test that calls every intent of [f]'s generated
/// navigator and checks the router went where the skeleton says: a target,
/// an `AppLocations` route, the placeholder, or the sign-in screen.
List<String> _intentTest(
  WiredFlow f,
  String pkg,
  Map<String, String> intents,
  Set<String> locations,
) {
  final outbound = f.spec.navigator!.outbound;
  final signIn = outbound.any((o) => o.name == 'requestSignIn');
  final body = <String>[];
  for (final o in outbound) {
    if (o.name == 'requestSignIn') {
      body.addAll([
        '    unawaited(navigator.requestSignIn());',
        '    await tester.pumpAndSettle();',
        '    expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);',
        "    router.go('/');",
        '    await tester.pumpAndSettle();',
      ]);
      continue;
    }
    final callArgs = [
      for (final a in o.args)
        a.endsWith('Id') ? 'const ${f.prefix}.$a(1)' : null,
    ];
    if (callArgs.contains(null)) continue;
    final route = intentRoute(o.name, o.args, intents, locations);
    final call = 'navigator.${o.name}(${callArgs.join(', ')})';
    body.addAll([
      if (o.returns == null) '    $call;' else '    unawaited($call);',
      '    await tester.pumpAndSettle();',
      "    expect(at(), ${route.expect.replaceAll('id.value', '1')});",
      "    router.go('/');",
      '    await tester.pumpAndSettle();',
    ]);
  }
  return [
    "  testWidgets('T-0087-AC4 every intent of ${f.module}\\'s navigator pushes a route', (tester) async {",
    '    final router = GoRouter(',
    // Any location of up to three segments matches, so the test sees where
    // a push went whatever the app's routes are.
    '      routes: [',
    "        GoRoute(path: '/', builder: (context, state) => const SizedBox()),",
    "        GoRoute(path: '/:s1', builder: (context, state) => const SizedBox(), routes: [",
    "          GoRoute(path: ':s2', builder: (context, state) => const SizedBox(), routes: [",
    "            GoRoute(path: ':s3', builder: (context, state) => const SizedBox()),",
    '          ]),',
    '        ]),',
    '      ],',
    '    );',
    '    addTearDown(router.dispose);',
    '    await tester.pumpWidget(MaterialApp.router(routerConfig: router));',
    '    final routerRef = RouterRef()..attach(router);',
    '    final navigator = ${f.navigator}Impl(routerRef${signIn ? ', _SignedOut()' : ''});',
    '    String at() => router.state.uri.toString();',
    ...body,
    '  });',
    '',
  ];
}
