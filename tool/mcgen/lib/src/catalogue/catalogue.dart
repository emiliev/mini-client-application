// The machine-readable module catalogue (T-0087): plan 01 section 6.4 as
// data, plus what `mcgen spec synth` and `mcgen fixtures` need to turn an
// entry into a spec and its backend into fixtures. `tool/mcgen/catalogue.yaml`
// is the file; `test/catalogue_test.dart` keeps it equal to the plan's table
// and to the tree.

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// Thrown for a catalogue that does not have the shape this file reads.
class CatalogueError implements Exception {
  CatalogueError(this.message);

  final String message;

  @override
  String toString() => 'catalogue.yaml: $message';
}

/// The whole catalogue.
class Catalogue {
  Catalogue._(
    this.groups,
    this.modules,
    this.resources,
    this.extras,
    this.wiringGroups,
  );

  /// Reads [text] (the contents of `catalogue.yaml`).
  factory Catalogue.parse(String text) {
    final doc = loadYaml(text);
    if (doc is! YamlMap) throw CatalogueError('not a map');
    if (doc['schema'] != 'mc-catalogue/1') {
      throw CatalogueError('schema must be mc-catalogue/1');
    }
    final groups = <String, List<String>>{
      for (final e in _map(doc, 'groups').entries)
        '${e.key}': [for (final d in e.value as YamlList) '$d'],
    };
    final resources = <String, Resource>{};
    for (final r in _list(doc, 'resources')) {
      final res = Resource._parse(r as YamlMap);
      if (resources.containsKey(res.name)) {
        throw CatalogueError('resource ${res.name} is listed twice');
      }
      resources[res.name] = res;
    }
    final modules = <CatalogueModule>[];
    for (final m in _list(doc, 'modules')) {
      modules.add(CatalogueModule._parse(m as YamlMap, groups));
    }
    final ids = <String>{};
    final paths = <String>{};
    for (final m in modules) {
      if (!ids.add(m.id)) throw CatalogueError('id ${m.id} is listed twice');
      if (!paths.add(m.path)) {
        throw CatalogueError('path ${m.path} is listed twice');
      }
      final res = m.synth?.resource;
      if (res != null && !resources.containsKey(res)) {
        throw CatalogueError('${m.id}: unknown resource $res');
      }
      for (final s in m.synth?.sections ?? const <SynthSection>[]) {
        if (!resources.containsKey(s.resource)) {
          throw CatalogueError(
            '${m.id}: unknown section resource ${s.resource}',
          );
        }
      }
    }
    final extras = [
      for (final e in _list(doc, 'extras'))
        Extra('${(e as YamlMap)['path']}', '${e['why']}'),
    ];
    final wiring = <String, String>{
      for (final e in _map(doc, 'wiring_groups').entries)
        '${e.key}': '${e.value}',
    };
    return Catalogue._(groups, modules, resources, extras, wiring);
  }

  /// Loads `catalogue.yaml` from [toolDir] (`tool/mcgen`).
  factory Catalogue.load(String toolDir) => Catalogue.parse(
    File(p.join(toolDir, 'catalogue.yaml')).readAsStringSync(),
  );

  /// Domain group -> its domains (plan 01 section 6.2).
  final Map<String, List<String>> groups;

  /// Every catalogue row, in the plan's order.
  final List<CatalogueModule> modules;

  /// Backend collections, by name.
  final Map<String, Resource> resources;

  /// Packages in the tree that the plan's table does not list.
  final List<Extra> extras;

  /// Feature domain -> the wiring group it joins (`tool/mcgen/mcgen.yaml`
  /// `wire.domains` must agree).
  final Map<String, String> wiringGroups;

  /// The entry whose module name (the path's last segment) is [name].
  CatalogueModule? byModule(String name) {
    for (final m in modules) {
      if (m.module == name || p.posix.basename(m.treePath) == name) return m;
    }
    return null;
  }

  /// The domain group of a feature [domain].
  String? groupOf(String domain) {
    for (final e in groups.entries) {
      if (e.value.contains(domain)) return e.key;
    }
    return null;
  }
}

/// A package the tree has and the plan does not list, with the reason.
class Extra {
  const Extra(this.path, this.why);

  final String path;
  final String why;
}

/// One row of plan 01 section 6.4.
class CatalogueModule {
  CatalogueModule._({
    required this.id,
    required this.path,
    required this.layer,
    required this.purpose,
    required this.dependsOn,
    required this.generators,
    required this.archetype,
    required this.size,
    required this.handLoc,
    required this.testLoc,
    required this.tree,
    required this.treeNote,
    required this.synth,
    required this.group,
  });

  factory CatalogueModule._parse(YamlMap m, Map<String, List<String>> groups) {
    final id = _str(m, 'id');
    final path = _str(m, 'path');
    String? group;
    if (path.startsWith('feature/')) {
      final domain = path.split('/')[1];
      for (final e in groups.entries) {
        if (e.value.contains(domain)) group = e.key;
      }
      if (group == null)
        throw CatalogueError('$id: domain $domain has no group');
    }
    final synth = m['synth'];
    return CatalogueModule._(
      id: id,
      path: path,
      layer: _str(m, 'layer'),
      purpose: _str(m, 'purpose'),
      dependsOn: _str(m, 'depends_on'),
      generators: [
        for (final g in (m['generators'] as YamlList?) ?? const []) '$g',
      ],
      archetype: _str(m, 'archetype'),
      size: m['size'] as String?,
      handLoc: m['hand_loc'] as int,
      testLoc: m['test_loc'] as int,
      tree: m['tree'] as String?,
      treeNote: m['tree_note'] as String?,
      synth: synth == null ? null : SynthHints._parse(id, synth as YamlMap),
      group: group,
    );
  }

  final String id;

  /// The plan's path.
  final String path;
  final String layer;
  final String purpose;
  final String dependsOn;
  final List<String> generators;

  /// `LD`, `SC`, ... (plan 01 section 6.1).
  final String archetype;

  /// `S`, `M`, `L` for features.
  final String? size;
  final int handLoc;
  final int testLoc;

  /// The path in the tree when it differs from [path] (a rename).
  final String? tree;
  final String? treeNote;
  final SynthHints? synth;

  /// The domain group of a feature, else null.
  final String? group;

  /// Where the package lives (or will live).
  String get treePath => tree ?? path;

  /// The package name: the tree path's last segment.
  String get module => p.posix.basename(treePath);

  /// `feature/<domain>/...` -> `<domain>`.
  String? get domain => path.startsWith('feature/') ? path.split('/')[1] : null;

  bool get isFeature => path.startsWith('feature/');
}

/// What `spec synth` reads besides the row itself.
class SynthHints {
  SynthHints._({
    required this.resource,
    required this.title,
    required this.kind,
    required this.choices,
    required this.rows,
    required this.sections,
    required this.fields,
  });

  factory SynthHints._parse(String id, YamlMap m) {
    for (final k in m.keys) {
      if (!const {
        'resource',
        'title',
        'kind',
        'choices',
        'rows',
        'sections',
        'fields',
      }.contains(k)) {
        throw CatalogueError('$id: synth.$k is not a known key');
      }
    }
    return SynthHints._(
      resource: m['resource'] as String?,
      title: m['title'] == null
          ? null
          : Bilingual(
              '${(m['title'] as YamlMap)['en']}',
              '${(m['title'] as YamlMap)['de']}',
            ),
      kind: m['kind'] as String?,
      choices: [for (final c in (m['choices'] as YamlList?) ?? const []) '$c'],
      rows: [
        for (final r in (m['rows'] as YamlList?) ?? const [])
          SynthRow('${(r as YamlMap)['key']}', '${r['label']}', '${r['de']}'),
      ],
      sections: [
        for (final s in (m['sections'] as YamlList?) ?? const [])
          SynthSection(
            '${(s as YamlMap)['name']}',
            '${s['resource']}',
            '${s['label']}',
            '${s['de']}',
          ),
      ],
      fields: [
        for (final f in (m['fields'] as YamlList?) ?? const []) '$f',
      ],
    );
  }

  /// The backend collection the module reads (or, for FW, writes).
  final String? resource;

  /// The screen's title, English and German: `{en: ..., de: ...}`.
  final Bilingual? title;

  /// ST: `choices` or `index`.
  final String? kind;

  /// ST choices: `theme_mode`, `density`, `reduce_motion`.
  final List<String> choices;

  /// ST index rows.
  final List<SynthRow> rows;

  /// DB sections.
  final List<SynthSection> sections;

  /// FW: the create fields (names in the resource) the form asks for.
  final List<String> fields;
}

/// A text in English and German.
class Bilingual {
  const Bilingual(this.en, this.de);

  final String en;
  final String de;
}

/// A settings index row: its key and its label in English and German.
class SynthRow {
  const SynthRow(this.key, this.label, this.de);

  final String key;
  final String label;
  final String de;
}

/// A dashboard section over one resource.
class SynthSection {
  const SynthSection(this.name, this.resource, this.label, this.de);

  final String name;
  final String resource;
  final String label;
  final String de;
}

/// A backend collection: what `mcgen fixtures` serves and `spec synth`
/// writes the DTOs, steps and examples of.
class Resource {
  Resource._({
    required this.name,
    required this.package,
    required this.item,
    required this.items,
    required this.itemDe,
    required this.itemsDe,
    required this.title,
    required this.idBase,
    required this.words,
    required this.image,
    required this.fields,
    required this.favouriteKind,
    required this.create,
    required this.doc,
  });

  factory Resource._parse(YamlMap m) {
    final name = _str(m, 'name');
    if (!RegExp(r'^[a-z][a-z_]*$').hasMatch(name)) {
      throw CatalogueError('resource name $name must be lower_snake');
    }
    final words = [
      for (final w in m['words'] as YamlList)
        [for (final x in w as YamlList) '$x'],
    ];
    if (words.length != 2 || words.any((w) => w.isEmpty)) {
      throw CatalogueError('resource $name: words must be two non-empty lists');
    }
    final create = m['create'] as YamlMap?;
    return Resource._(
      name: name,
      package: _str(m, 'package'),
      item: _str(m, 'item'),
      items: _str(m, 'items'),
      itemDe: _str(m, 'item_de'),
      itemsDe: _str(m, 'items_de'),
      title: (m['title'] as String?) ?? 'name',
      idBase: m['id_base'] as int,
      words: words,
      image: m['image'] as String?,
      fields: [
        for (final f in (m['fields'] as YamlList?) ?? const [])
          ResourceField._parse(name, f as YamlMap),
      ],
      favouriteKind: m['favourite_kind'] as String?,
      create: create == null ? null : ResourceCreate._parse(name, create),
      doc: _str(m, 'doc'),
    );
  }

  /// The collection: `v1/<path>`, fixture sets `<name>.default`, ...
  final String name;

  /// The fixture package that serves it (`mc_fixtures_characters`).
  final String package;

  /// Singular and plural nouns, English and German.
  final String item;
  final String items;
  final String itemDe;
  final String itemsDe;

  /// The title field's name (`name` or `title`).
  final String title;

  /// The first record's id.
  final int idBase;

  /// Two word lists; the titles are every `"<first> <second>"`, in order.
  final List<List<String>> words;

  /// The image field's name, if the records have one.
  final String? image;

  /// The other fields, in wire order after id, title and image.
  final List<ResourceField> fields;

  /// The kind on `/v1/me/favourites/:kind/:id`, if the item can be one.
  final String? favouriteKind;

  /// `POST /v1/me/<path>`, if the user can create one.
  final ResourceCreate? create;

  /// One sentence about what a record is.
  final String doc;

  /// The URL path segment: `team_ups` -> `team-ups`.
  String get path => name.replaceAll('_', '-');

  /// Every title, sorted by code unit (the list's default order).
  List<String> get titles {
    final out = [
      for (final a in words[0])
        for (final b in words[1]) '$a $b',
    ]..sort();
    return out;
  }
}

/// A record field besides id, title and image.
class ResourceField {
  ResourceField._(this.name, this.type, this.values, this.min, this.max);

  factory ResourceField._parse(String resource, YamlMap m) {
    final name = _str(m, 'name');
    final type = _str(m, 'type');
    if (!const {'String', 'int', 'bool'}.contains(type)) {
      throw CatalogueError(
        'resource $resource.$name: type must be String, int or bool',
      );
    }
    final values = [
      for (final v in (m['values'] as YamlList?) ?? const []) '$v',
    ];
    if (type == 'String' && values.isEmpty) {
      throw CatalogueError(
        'resource $resource.$name: a String field needs values',
      );
    }
    if (type == 'int' && (m['min'] == null || m['max'] == null)) {
      throw CatalogueError(
        'resource $resource.$name: an int field needs min and max',
      );
    }
    return ResourceField._(
      name,
      type,
      values,
      m['min'] as int?,
      m['max'] as int?,
    );
  }

  final String name;

  /// `String`, `int` or `bool`.
  final String type;
  final List<String> values;
  final int? min;
  final int? max;
}

/// What a create request takes.
class ResourceCreate {
  ResourceCreate._(this.idPrefix, this.fields);

  factory ResourceCreate._parse(String resource, YamlMap m) => ResourceCreate._(
    _str(m, 'id_prefix'),
    [
      for (final f in m['fields'] as YamlList)
        CreateField(
          _str(f as YamlMap, 'name'),
          _str(f, 'label'),
          _str(f, 'label_de'),
          f['max'] as int,
          _str(f, 'example'),
        ),
    ],
  );

  /// The new ids are `<id_prefix>-<n>`, n from 1.
  final String idPrefix;

  /// The body fields; the first is the title (unique per user).
  final List<CreateField> fields;
}

/// One text field of a create request.
class CreateField {
  const CreateField(
    this.name,
    this.label,
    this.labelDe,
    this.max,
    this.example,
  );

  final String name;
  final String label;
  final String labelDe;

  /// The longest value the backend accepts, after trimming.
  final int max;

  /// A value the backend accepts, for the scenarios.
  final String example;
}

String _str(YamlMap m, String key) {
  final v = m[key];
  if (v == null) throw CatalogueError('missing "$key" in $m');
  return '$v';
}

YamlMap _map(YamlMap m, String key) {
  final v = m[key];
  if (v is! YamlMap) throw CatalogueError('"$key" must be a map');
  return v;
}

YamlList _list(YamlMap m, String key) {
  final v = m[key];
  if (v is! YamlList) throw CatalogueError('"$key" must be a list');
  return v;
}
