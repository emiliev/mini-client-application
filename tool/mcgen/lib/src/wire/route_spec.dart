// A wiring group's route spec, `app/wiring/<group>_wiring/routes.yaml`
// (schema `mcgen-routes/1`, T-0079, the ADR-0018 amendment): what wire needs
// to write the group's route libraries, `RouteTargets`, their
// implementation, the barrel, the DI initializers and the group's
// `AppLocations` entries. Prose is not here: wire carries every doc comment
// over from the files (dart_carry.dart). What cannot be derived (a target's
// signature and the expression that builds its flow, a bespoke impl field)
// is spelled out, as Dart text.

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

const routeSpecFile = 'routes.yaml';

Never _bad(String file, String why) => throw StateError('$file: $why');

String _str(YamlMap m, String key, String file, {String? or}) {
  final v = m[key];
  if (v == null && or != null) return or;
  if (v is! String && v is! num) _bad(file, '"$key" must be a string');
  return '$v';
}

String? _opt(YamlMap m, String key) => m[key] == null ? null : '${m[key]}';

List<YamlMap> _maps(YamlMap m, String key, String file) {
  final v = m[key];
  if (v == null) return const [];
  if (v is! YamlList) _bad(file, '"$key" must be a list');
  return [
    for (final x in v)
      x is YamlMap ? x : _bad(file, '"$key" holds a non-map item'),
  ];
}

List<String> _strings(YamlMap m, String key) {
  final v = m[key];
  return v is YamlList ? [for (final x in v) '$x'] : const [];
}

/// A feature whose navigator the group's targets take.
class RouteFlow {
  RouteFlow(
    this.module,
    this.navigator,
    this.field, {
    this.implPrefix,
    this.diPrefix,
  });

  final String module;
  final String navigator;

  /// The impl's constructor parameter (and `_field`).
  final String field;
  final String? implPrefix;
  final String? diPrefix;
}

/// An impl argument besides the navigators: a clock, a seed.
class RouteField {
  RouteField(this.type, this.name, this.resolve);

  final String type;
  final String name;

  /// What the DI initializer passes for it (Dart).
  final String resolve;
}

/// One member of `RouteTargets`.
class RouteTarget {
  RouteTarget(this.returns, this.signature, this.build, {this.module});

  /// The flow type, unprefixed.
  final String returns;

  /// `name(params)`, as the interface declares it.
  final String signature;

  /// The impl's expression (Dart, with the impl's prefixes).
  final String build;

  /// The feature it builds (for the impl's prefix), or null.
  final String? module;
}

/// A typed route's parameter (a path parameter or a query parameter).
class RouteParam {
  RouteParam(this.name, this.type);

  final String name;
  final String type;

  bool get nullable => type.endsWith('?');
}

/// An `AppLocations` entry.
class RouteLocation {
  RouteLocation(this.name, this.params, {this.code});

  final String name;

  /// The method's parameters: `{name, type, key, value}` (key: the query
  /// key or path parameter; value: the string written, default the name).
  final List<({String name, String type, String key, String value, bool named})>
  params;

  /// The whole member, verbatim (a location no rule writes), or null.
  final String? code;
}

class RouteNode {
  RouteNode({
    required this.cls,
    required this.path,
    required this.name,
    required this.call,
    this.params = const [],
    this.children = const [],
    this.result,
    this.keepBuild = false,
    this.location,
  });

  final String cls;
  final String path;
  final String name;

  /// The `RouteTargets` call the route makes (`store(category: id)`).
  final String call;
  final List<RouteParam> params;
  final List<RouteNode> children;

  /// The app-level type a result route ends with, or null.
  final String? result;

  /// The build body is a keep region (ADR-0016): bespoke code.
  final bool keepBuild;
  final RouteLocation? location;

  /// This route and its children, depth first.
  Iterable<RouteNode> get all sync* {
    yield this;
    for (final c in children) {
      yield* c.all;
    }
  }
}

class RouteLibrary {
  RouteLibrary(this.file, this.routes, {this.imports = const []});

  /// The file stem under `lib/src/routes/` (`characters_routes`).
  final String file;
  final List<RouteNode> routes;
  final List<String> imports;

  /// `charactersRoutes`.
  String get getter {
    final parts = file.split('_');
    return [
      parts.first,
      for (final x in parts.skip(1)) '${x[0].toUpperCase()}${x.substring(1)}',
    ].join();
  }
}

class GroupRouteSpec {
  GroupRouteSpec({
    required this.group,
    required this.flows,
    required this.fields,
    required this.targets,
    required this.libraries,
    this.targetsImports = const [],
    this.implImports = const [],
    this.diImports = const [],
    this.exports = const [],
    this.file = '',
  });

  /// Reads [path] (absolute); null when there is no route spec.
  static GroupRouteSpec? read(String root, String groupDir) {
    final path = p.join(root, groupDir, routeSpecFile);
    final f = File(path);
    if (!f.existsSync()) return null;
    final rel = '$groupDir/$routeSpecFile';
    final y = loadYaml(f.readAsStringSync());
    if (y is! YamlMap) _bad(rel, 'not a YAML map');
    if (y['schema'] != 'mcgen-routes/1')
      _bad(rel, 'schema must be mcgen-routes/1');
    RouteNode node(YamlMap m) {
      final loc = m['location'];
      RouteLocation? location;
      if (loc is String) {
        location = RouteLocation(loc, const []);
      } else if (loc is YamlMap) {
        location = RouteLocation(
          _str(loc, 'name', rel),
          [
            for (final x in _maps(loc, 'params', rel))
              (
                name: _str(x, 'name', rel),
                type: _str(x, 'type', rel),
                key: _str(x, 'key', rel, or: _str(x, 'name', rel)),
                value: _str(x, 'value', rel, or: _str(x, 'name', rel)),
                named: x['named'] == true,
              ),
          ],
          code: _opt(loc, 'code'),
        );
      }
      return RouteNode(
        cls: _str(m, 'class', rel),
        path: _str(m, 'path', rel),
        name: _str(m, 'name', rel),
        call: _str(m, 'call', rel),
        params: [
          for (final x in _maps(m, 'params', rel))
            RouteParam(_str(x, 'name', rel), _str(x, 'type', rel)),
        ],
        children: [for (final c in _maps(m, 'children', rel)) node(c)],
        result: _opt(m, 'result'),
        keepBuild: m['keep_build'] == true,
        location: location,
      );
    }

    return GroupRouteSpec(
      file: rel,
      group: _str(y, 'group', rel),
      flows: [
        for (final x in _maps(y, 'flows', rel))
          RouteFlow(
            _str(x, 'module', rel),
            _str(x, 'navigator', rel),
            _str(x, 'field', rel),
            implPrefix: _opt(x, 'impl_prefix'),
            diPrefix: _opt(x, 'di_prefix'),
          ),
      ],
      fields: [
        for (final x in _maps(y, 'fields', rel))
          RouteField(
            _str(x, 'type', rel),
            _str(x, 'name', rel),
            _str(x, 'resolve', rel),
          ),
      ],
      targets: [
        for (final x in _maps(y, 'targets', rel))
          RouteTarget(
            _str(x, 'returns', rel),
            _str(x, 'signature', rel),
            _str(x, 'build', rel),
            module: _opt(x, 'module'),
          ),
      ],
      libraries: [
        for (final x in _maps(y, 'libraries', rel))
          RouteLibrary(
            _str(x, 'file', rel),
            [for (final r in _maps(x, 'routes', rel)) node(r)],
            imports: _strings(x, 'imports'),
          ),
      ],
      targetsImports: _strings(y, 'targets_imports'),
      implImports: _strings(y, 'impl_imports'),
      diImports: _strings(y, 'di_imports'),
      exports: _strings(y, 'exports'),
    );
  }

  final String file;
  final String group;
  final List<RouteFlow> flows;
  final List<RouteField> fields;
  final List<RouteTarget> targets;
  final List<RouteLibrary> libraries;
  final List<String> targetsImports;
  final List<String> implImports;
  final List<String> diImports;

  /// Extra barrel exports, whole directives.
  final List<String> exports;

  Iterable<RouteNode> get routes => [
    for (final l in libraries)
      for (final r in l.routes) ...r.all,
  ];
}
