// The files of a wiring group that has a route spec (`routes.yaml`, T-0079):
// a group the app had written by hand, now regenerated from its spec, plus
// any generated flow of its domain. Every Dart file is written with doc
// placeholders and has its prose carried over after formatting
// (dart_carry.dart), so a group's own prose stays where it was.

import 'package:mcgen/src/wire/dart_carry.dart';
import 'package:mcgen/src/wire/groups.dart';
import 'package:mcgen/src/wire/route_spec.dart';

const _d = docPlaceholder;

String _q(String s) => "'$s'";

String _annotation(RouteNode r, {required bool top}) {
  final args = [
    'path: ${_q(r.path)}',
    'name: ${_q(r.name)}',
    if (r.children.isNotEmpty)
      'routes: [${[for (final c in r.children) _annotation(c, top: false)].join(', ')}]',
  ].join(', ');
  return '${top ? '@' : ''}TypedGoRoute<${r.cls}>($args)';
}

String _expr(RouteNode r, String targets) {
  final call = 'diContainer<$targets>().${r.call}';
  if (r.result == null) return call;
  return 'FlowResultRoute<${r.result}>(extra: state.extra, builder: (complete) => $call)';
}

List<String> _routeClass(RouteNode r, String targets, {required bool top}) {
  final ctor = r.params.isEmpty
      ? ''
      : '{${[for (final x in r.params) x.nullable ? 'this.${x.name}' : 'required this.${x.name}'].join(', ')}}';
  return [
    '',
    _d,
    if (top) _annotation(r, top: true),
    'class ${r.cls} extends GoRouteData with \$${r.cls} {',
    '  const ${r.cls}($ctor);',
    if (r.params.isNotEmpty) '',
    for (final x in r.params) ...['  $_d', '  final ${x.type} ${x.name};'],
    '',
    '  @override',
    if (r.keepBuild) ...[
      '  Widget build(BuildContext context, GoRouterState state) {',
      '    // mcgen:keep route.${r.cls}.build',
      '    return ${_expr(r, targets)};',
      '    // mcgen:end route.${r.cls}.build',
      '  }',
    ] else
      '  Widget build(BuildContext context, GoRouterState state) => ${_expr(r, targets)};',
    '}',
  ];
}

List<String> _sorted(Iterable<String> directives) => sortedDirectives(
  {...directives}.toList(),
);

/// The Dart files of [g] (root-relative path -> unformatted text with
/// placeholders; wire formats them and carries the prose over).
Map<String, String> emitSpecGroup(WiringGroup g, GroupRouteSpec spec) {
  final pkg = g.package;
  final dir = g.dir;
  final pascalName = g.pascalName;
  final targets = '${pascalName}RouteTargets';
  final out = <String, String>{};
  final gen = g.flows;
  final genLib = gen.isEmpty ? null : '${g.name}_generated_routes';

  String barrel(String module) => "import 'package:$module/$module.dart'";

  // --- route libraries -------------------------------------------------------
  for (final lib in spec.libraries) {
    final results = lib.routes.any((r) => r.all.any((x) => x.result != null));
    out['$dir/lib/src/routes/${lib.file}.dart'] = [
      ..._sorted([
        if (results) "import 'package:app_core/app_core.dart';",
        "import 'package:flutter/widgets.dart';",
        "import 'package:go_router/go_router.dart';",
        "import 'package:mc_di/mc_di.dart';",
        "import 'package:$pkg/src/routes/route_targets.dart';",
        for (final i in lib.imports) "import '$i';",
      ]),
      '',
      "part '${lib.file}.g.dart';",
      '',
      _d,
      'List<RouteBase> get ${lib.getter} => \$appRoutes;',
      for (final r in lib.routes) ...[
        ..._routeClass(r, targets, top: true),
        for (final c in r.all.skip(1)) ..._routeClass(c, targets, top: false),
      ],
      '',
    ].join('\n');
  }
  // The generated flows have their own targets (T-0079): the group's own
  // RouteTargets stays as its spec writes it, so the tests that fake it never
  // see a member they do not implement.
  final genTargets = '${pascalName}GeneratedRouteTargets';
  final genTargetsFile = '${g.name}_generated_targets';
  if (genLib != null) {
    final results = gen.any((f) => f.result != null);
    out['$dir/lib/src/routes/$genLib.dart'] = [
      wireHeader.trimRight(),
      '',
      ..._sorted([
        if (results) "import 'package:app_core/app_core.dart';",
        "import 'package:flutter/widgets.dart';",
        "import 'package:go_router/go_router.dart';",
        "import 'package:mc_di/mc_di.dart';",
        "import 'package:$pkg/src/routes/$genTargetsFile.dart';",
      ]),
      '',
      "part '$genLib.g.dart';",
      '',
      docDefault(
        'The ${g.name} group\'s generated flows (`mcgen wire`, T-0079): one\n'
        'absolute route each; the app nests them under home (F-0049).',
      ),
      'List<RouteBase> get ${camel(g.name)}GeneratedRoutes => \$appRoutes;',
      for (final f in gen) ...[
        '',
        docDefault('`${f.path}`: ${f.module}\'s flow (generated).'),
        "@TypedGoRoute<${f.route}>(path: '${f.path}', name: '${f.module}')",
        'class ${f.route} extends GoRouteData with \$${f.route} {',
        '  const ${f.route}(${f.routeParams});',
        if (f.routeFields.isNotEmpty) '',
        ...f.routeFields,
        '',
        '  @override',
        '  Widget build(BuildContext context, GoRouterState state) =>',
        if (f.result == null)
          '      diContainer<$genTargets>().${f.targetCall};'
        else
          '      FlowResultRoute<${f.result}>(extra: state.extra, builder: (complete) => '
              'diContainer<$genTargets>().${f.targetCall});',
        '}',
      ],
      '',
    ].join('\n');
    out['$dir/lib/src/routes/$genTargetsFile.dart'] = [
      wireHeader.trimRight(),
      '',
      ..._sorted([
        if (results) "import 'package:flutter/foundation.dart';",
        for (final f in gen) "${barrel(f.module)} as ${f.prefix};",
      ]),
      '',
      docDefault(
        'What the ${g.name} group\'s generated routes build (R15, T-0079): one\n'
        'member per generated flow.',
      ),
      'abstract interface class $genTargets {',
      for (final f in gen) ...[
        '  ${docDefault('${f.module}: `${f.path}`.')}',
        '  ${f.prefix}.${f.flow} ${f.targetSig};',
        '',
      ],
      '}',
      '',
      docDefault(
        'Builds each generated route\'s flow (unannotated: no generator reads it).',
      ),
      'class ${genTargets}Impl implements $genTargets {',
      '  const ${genTargets}Impl({',
      for (final f in gen) ...[
        '    required ${f.prefix}.${f.navigator} ${f.target},',
        for (final x in f.implFields) '    required ${x.type} ${x.name},',
      ],
      '  }) : ${[
        for (final f in gen) ...[
          '_${f.target} = ${f.target}',
          for (final x in f.implFields) '_${x.name} = ${x.name}',
        ],
      ].join(', ')};',
      '',
      for (final f in gen) ...[
        '  final ${f.prefix}.${f.navigator} _${f.target};',
        for (final x in f.implFields) '  final ${x.type} _${x.name};',
      ],
      for (final f in gen) ...[
        '',
        '  @override',
        '  ${f.prefix}.${f.flow} ${f.targetSig} =>',
        '      ${f.prefix}.${f.flow}(navigator: _${f.target}${f.flowArgs});',
      ],
      '}',
      '',
    ].join('\n');
  }

  // --- RouteTargets: the spec's own ------------------------------------------
  out['$dir/lib/src/routes/route_targets.dart'] = [
    ..._sorted([
      for (final f in spec.flows) "${barrel(f.module)};",
      for (final i in spec.targetsImports) "import '$i';",
    ]),
    '',
    _d,
    'abstract interface class $targets {',
    for (final t in spec.targets) ...[
      '  $_d',
      '  ${t.returns} ${t.signature};',
      '',
    ],
    '}',
    '',
  ].join('\n');

  // --- the implementation ----------------------------------------------------
  final prefixOf = {for (final f in spec.flows) f.module: f.implPrefix};
  out['$dir/lib/src/routes/route_targets_impl.dart'] = [
    ..._sorted([
      "import 'package:$pkg/src/routes/route_targets.dart';",
      for (final f in spec.flows)
        "${barrel(f.module)}${f.implPrefix == null ? '' : ' as ${f.implPrefix}'};",
      for (final i in spec.implImports) "import '$i';",
    ]),
    '',
    _d,
    'class ${targets}Impl implements $targets {',
    '  const ${targets}Impl({',
    for (final f in spec.flows)
      '    required ${f.implPrefix == null ? '' : '${f.implPrefix}.'}${f.navigator} ${f.field},',
    for (final x in spec.fields) '    required ${x.type} ${x.name},',
    '  }) : ${[
      for (final f in spec.flows) '_${f.field} = ${f.field}',
      for (final x in spec.fields) '_${x.name} = ${x.name}',
    ].join(', ')};',
    '',
    for (final f in spec.flows)
      '  final ${f.implPrefix == null ? '' : '${f.implPrefix}.'}${f.navigator} _${f.field};',
    for (final x in spec.fields) '  final ${x.type} _${x.name};',
    for (final t in spec.targets) ...[
      '',
      '  $_d',
      '  @override',
      '  ${switch (prefixOf[t.module]) {
        final String px => '$px.',
        null => '',
      }}${t.returns} ${t.signature} => ${t.build};',
    ],
    '}',
    '',
  ].join('\n');

  // --- the barrel ------------------------------------------------------------
  final libs = [
    for (final l in spec.libraries) l.file,
    ?genLib,
  ];
  final classes = {
    for (final l in spec.libraries)
      l.file: [for (final r in l.routes) ...r.all.map((x) => x.cls)]..sort(),
    // The generated routes' own getter is exported too: the app lists it
    // next to the group's (wirings.dart), so the group's own routes, and the
    // tests that check them, never change when a flow joins.
    if (genLib != null)
      genLib: [
        for (final f in gen) f.route,
        '${camel(g.name)}GeneratedRoutes',
      ]..sort(),
  };
  out['$dir/lib/$pkg.dart'] = [
    ..._sorted([
      "import 'package:go_router/go_router.dart';",
      for (final l in spec.libraries)
        "import 'package:$pkg/src/routes/${l.file}.dart';",
    ]),
    '',
    ..._sorted([
      "export 'package:$pkg/src/di/${pkg}_di_initializer.dart' show ${g.initializer};",
      "export 'package:$pkg/src/di/di_initializer.dart' show ${pascalName}NavigatorsDIInitializer;",
      for (final l in libs)
        "export 'package:$pkg/src/routes/$l.dart' show ${classes[l]!.join(', ')};",
      "export 'package:$pkg/src/routes/route_targets.dart' show $targets;",
      if (genLib != null)
        "export 'package:$pkg/src/routes/$genTargetsFile.dart' show $genTargets;",
      ...spec.exports,
    ]),
    '',
    _d,
    'List<RouteBase> get ${g.routesGetter} => <RouteBase>[${[for (final l in spec.libraries) '...${l.getter}'].join(', ')}];',
    '',
  ].join('\n');

  // --- the DI initializers ---------------------------------------------------
  out['$dir/lib/src/di/${pkg}_di_initializer.dart'] = [
    "import 'dart:async';",
    '',
    ..._sorted([
      "import 'package:get_it/get_it.dart';",
      "import 'package:mc_di/mc_di.dart';",
      "import 'package:$pkg/src/di/di_initializer.dart';",
      "import 'package:$pkg/src/routes/route_targets.dart';",
      "import 'package:$pkg/src/routes/route_targets_impl.dart';",
      for (final f in spec.flows)
        "${barrel(f.module)}${f.diPrefix == null ? '' : ' as ${f.diPrefix}'};",
      for (final i in spec.diImports) "import '$i';",
      if (genLib != null)
        "import 'package:$pkg/src/routes/$genTargetsFile.dart';",
      for (final f in gen) "${barrel(f.module)} as ${f.prefix};",
    ]),
    '',
    _d,
    'class ${g.initializer} extends McDIInitializer {',
    '  const ${g.initializer}() : super(_init);',
    '',
    '  static FutureOr<void> _init(GetIt getIt, String? environment) async {',
    '    await const ${pascalName}NavigatorsDIInitializer().init(getIt);',
    '    getIt.registerLazySingleton<$targets>(',
    '      () => ${targets}Impl(',
    for (final f in spec.flows)
      '        ${f.field}: getIt<${f.diPrefix == null ? '' : '${f.diPrefix}.'}${f.navigator}>(),',
    for (final x in spec.fields) '        ${x.name}: ${x.resolve},',
    '      ),',
    '    );',
    if (gen.isNotEmpty) ...[
      '    getIt.registerLazySingleton<$genTargets>(',
      '      () => ${genTargets}Impl(',
      for (final f in gen) ...[
        '        ${f.target}: getIt<${f.prefix}.${f.navigator}>(),',
        for (final x in f.implFields) '        ${x.name}: ${x.resolve},',
      ],
      '      ),',
      '    );',
    ],
    '  }',
    '}',
    '',
  ].join('\n');

  out['$dir/lib/src/di/di_initializer.dart'] = [
    "import 'dart:async';",
    '',
    "import 'package:get_it/get_it.dart';",
    "import 'package:injectable/injectable.dart';",
    "import 'package:mc_di/mc_di.dart';",
    "import 'package:$pkg/src/di/di_initializer.config.dart';",
    '',
    _d,
    'class ${pascalName}NavigatorsDIInitializer extends McDIInitializer {',
    '  const ${pascalName}NavigatorsDIInitializer() : super(_init);',
    '}',
    '',
    '@InjectableInit()',
    'FutureOr<GetIt> _init(GetIt getIt, String? environment) =>',
    '    getIt.init(environment: environment);',
    '',
  ].join('\n');
  return out;
}

/// The `AppLocations` member of [r] (unformatted, with a placeholder).
///
/// [inherited] are the ancestors' parameters: a child of `/books/:id` takes
/// `id` from its parent. A path segment no parameter names is an error that
/// names [spec] and the route.
String? locationMember(
  RouteNode r,
  String fullPath, {
  List<RouteParam> inherited = const [],
  String spec = 'routes.yaml',
}) {
  final loc = r.location;
  if (loc == null) return null;
  if (loc.code != null) return '  $_d\n  ${loc.code}';
  final pathParams = RegExp(r':(\w+)')
      .allMatches(fullPath)
      .map((m) => m[1]!)
      .toList();
  ({String name, String type, String key, String value, bool named}) asLoc(
    RouteParam x,
  ) => (name: x.name, type: x.type, key: x.name, value: x.name, named: false);
  final own = loc.params.isNotEmpty
      ? loc.params
      : [for (final x in r.params) asLoc(x)];
  final params = [
    // The path segments the route's own parameters leave out come from
    // its ancestors, in path order.
    for (final k in pathParams)
      if (!own.any((p) => p.key == k))
        for (final x in inherited.reversed)
          if (x.name == k) asLoc(x),
    ...own,
  ];
  for (final k in pathParams) {
    if (!params.any((p) => p.key == k)) {
      throw StateError(
        '$spec: ${r.cls}: no parameter names the path segment ":$k" of '
        '$fullPath (add it to the route\'s params, or to its location\'s)',
      );
    }
  }
  String pathText() => fullPath.replaceAllMapped(RegExp(r':(\w+)'), (m) {
    final x = params.firstWhere((p) => p.key == m[1]);
    final base = x.type.replaceAll('?', '');
    return base == 'String'
        ? '\${Uri.encodeComponent(${x.name})}'
        : '\$${x.name}';
  });
  final query = [
    for (final x in params)
      if (!pathParams.contains(x.key)) x,
  ];
  final path = [
    for (final x in params)
      if (pathParams.contains(x.key)) x,
  ];
  if (query.isEmpty && path.isEmpty) {
    return "  $_d\n  static const String ${loc.name} = ${_q(fullPath)};";
  }
  if (query.isEmpty) {
    return '  $_d\n  static String ${loc.name}(${[for (final x in path) '${x.type} ${x.name}'].join(', ')}) => ${_q(pathText())};';
  }
  if (query.length == 1 && path.isEmpty && !query.single.named) {
    final x = query.single;
    return '  $_d\n  static String ${loc.name}([${x.type} ${x.name}]) => Uri(path: ${_q(fullPath)}, '
        "queryParameters: ${x.name} == null ? null : {'${x.key}': ${x.value}}).toString();";
  }
  return [
    '  $_d',
    '  static String ${loc.name}({${[for (final x in query) '${x.type} ${x.name}'].join(', ')}}) {',
    '    final query = {',
    for (final x in query)
      "      if (${x.name} != null) '${x.key}': ${x.value},",
    '    };',
    '    return Uri(path: ${_q(pathText())}, queryParameters: query.isEmpty ? null : query).toString();',
    '  }',
  ].join('\n');
}

/// `app/wiring/app_core/locations.yaml` (`mcgen-locations/1`, T-0079): the
/// app's own `AppLocations` entries (home, the placeholder, the catalogue),
/// verbatim, around the groups' ones, and the file's imports.
const appLocationsSpec = 'app/wiring/app_core/locations.yaml';
const appLocationsPath =
    'app/wiring/app_core/lib/src/locations/app_locations.dart';

/// `AppLocations` (unformatted, with placeholders): [before], then each
/// spec-driven group's routes with a `location:` in [groups] order, then
/// [after].
String appLocations(
  Iterable<GroupRouteSpec> groups, {
  required List<String> imports,
  required List<String> before,
  required List<String> after,
}) {
  final members = <String>[
    for (final b in before) '  $_d\n  $b',
    for (final g in groups)
      for (final lib in g.libraries)
        for (final r in lib.routes) ..._locations(r, '', const [], g.file),
    for (final a in after) '  $_d\n  $a',
  ];
  return [
    ..._sorted([for (final i in imports) "import '$i';"]),
    '',
    _d,
    'abstract final class AppLocations {',
    members.join('\n\n'),
    '}',
    '',
  ].join('\n');
}

Iterable<String> _locations(
  RouteNode r,
  String parent,
  List<RouteParam> inherited,
  String spec,
) sync* {
  final full = r.path.startsWith('/') ? r.path : '$parent/${r.path}';
  final m = locationMember(r, full, inherited: inherited, spec: spec);
  if (m != null) yield m;
  for (final c in r.children) {
    yield* _locations(c, full, [...inherited, ...r.params], spec);
  }
}
