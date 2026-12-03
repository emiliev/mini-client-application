// The stand-ins an analysis overlay needs for what the stock generators do
// not write (see analyze.dart): injectable's `init`, `flow_scope.dart` (written
// by `mcgen wire` after gen) and the gen-l10n classes. Each has the
// signatures of the real output, and nothing else.

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

/// Writes the stand-ins into the overlay [dir] of a package. [onDisk] is its
/// own relative paths.
void writeStubs(String dir, {required Set<String> onDisk}) {
  final libTexts = [
    for (final rel in onDisk)
      if (rel.startsWith('lib/') && rel.endsWith('.dart'))
        File(p.join(dir, rel)).readAsStringSync(),
  ];
  if (libTexts.any((t) => t.contains('di_initializer.config.dart'))) {
    _write(
      p.join(dir, 'lib/src/di/di_initializer.config.dart'),
      "import 'package:get_it/get_it.dart';\n"
      "import 'package:injectable/injectable.dart';\n\n"
      '/// Stand-in for injectable\'s output (mcgen analyse).\n'
      'extension GetItInjectableX on GetIt {\n'
      '  GetIt init({String? environment, EnvironmentFilter? environmentFilter}) =>\n'
      '      this;\n'
      '}\n',
    );
  }
  if (!onDisk.contains('lib/src/di/flow_scope.dart')) {
    for (final t in libTexts) {
      final m = RegExp(r'rootImports:\s*(\w+)').firstMatch(t);
      if (m != null) {
        _write(
          p.join(dir, 'lib/src/di/flow_scope.dart'),
          "import 'package:mc_di/mc_di.dart';\n\n"
          "/// Stand-in for `mcgen wire`'s list (mcgen analyse).\n"
          'const List<RootImport<Object>> ${m[1]} = [];\n',
        );
        break;
      }
    }
  }
  if (File(p.join(dir, 'l10n.gen.yaml')).existsSync()) {
    final stub = l10nStub(dir);
    if (stub != null) _write(p.join(dir, stub.$1), stub.$2);
  }
}

void _write(String path, String text) {
  File(path)
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(text);
}

/// The gen-l10n class of the package at [dir] (its `l10n.gen.yaml` and ARBs), as
/// a stand-in: (relative output path, text), or null when the yaml names no
/// output.
(String, String)? l10nStub(String dir) {
  final yaml = loadYaml(File(p.join(dir, 'l10n.gen.yaml')).readAsStringSync());
  if (yaml is! YamlMap) return null;
  final arbDir = '${yaml['arb-dir'] ?? 'lib/l10n'}';
  final template = '${yaml['template-arb-file'] ?? ''}';
  final file = '${yaml['output-localization-file'] ?? ''}';
  final klass = '${yaml['output-class'] ?? 'AppLocalizations'}';
  final outDir = '${yaml['output-dir'] ?? arbDir}';
  if (template.isEmpty || file.isEmpty) return null;
  final arb = File(p.join(dir, arbDir, template));
  if (!arb.existsSync()) return null;
  final json = jsonDecode(arb.readAsStringSync()) as Map<String, Object?>;
  final members = StringBuffer();
  for (final e in json.entries) {
    if (e.key.startsWith('@') || e.value is! String) continue;
    final message = e.value! as String;
    final meta = json['@${e.key}'];
    final declared = meta is Map && meta['placeholders'] is Map
        ? (meta['placeholders']! as Map).cast<String, Object?>()
        : const <String, Object?>{};
    // As gen-l10n does (flutter_tools, lib/src/localizations/
    // gen_l10n_types.dart, class Message): the placeholders of `@key` in
    // declaration order, then those the message uses without declaring them,
    // sorted by name; `num` for a plural, `String` for a select, `Object`
    // otherwise.
    final params = <(String, String)>[
      for (final d in declared.entries) (d.key, _type(d.value)),
      ...undeclaredPlaceholders(message, declared.keys.toSet()),
    ];
    if (params.isEmpty) {
      members.writeln('  String get ${e.key};');
    } else {
      members.writeln(
        '  String ${e.key}(${[for (final (n, t) in params) '$t $n'].join(', ')});',
      );
    }
  }
  return (
    p.posix.join(outDir, file),
    "import 'package:flutter/widgets.dart';\n\n"
        "/// Stand-in for gen-l10n's output (mcgen analyse): the signatures only.\n"
        'abstract class $klass {\n'
        '  const $klass();\n\n'
        '  static $klass of(BuildContext context) => throw UnimplementedError();\n\n'
        '  static const LocalizationsDelegate<$klass> delegate = _Delegate();\n\n'
        '  static const List<LocalizationsDelegate<Object?>> localizationsDelegates = [delegate];\n\n'
        "  static const List<Locale> supportedLocales = [Locale('en')];\n\n"
        '$members}\n\n'
        'class _Delegate extends LocalizationsDelegate<$klass> {\n'
        '  const _Delegate();\n\n'
        '  @override\n'
        '  bool isSupported(Locale locale) => true;\n\n'
        '  @override\n'
        '  Future<$klass> load(Locale locale) => throw UnimplementedError();\n\n'
        '  @override\n'
        '  bool shouldReload(_Delegate old) => false;\n'
        '}\n',
  );
}

String _type(Object? placeholder) {
  final t = placeholder is Map ? placeholder['type'] : null;
  return switch (t) {
    'int' => 'int',
    'double' => 'double',
    'num' => 'num',
    'DateTime' => 'DateTime',
    'String' => 'String',
    _ => 'Object',
  };
}

/// The placeholders [message] uses that [declared] does not: (name, type),
/// sorted by name.
List<(String, String)> undeclaredPlaceholders(
  String message,
  Set<String> declared,
) {
  final types = <String, String>{};
  _scan(message, 0, types, declared, nested: false);
  return [for (final k in types.keys.toList()..sort()) (k, types[k]!)];
}

/// Scans ICU text from [i]; at [nested], up to the `}` that closes the
/// option body. Returns the offset after what it read.
int _scan(
  String m,
  int i,
  Map<String, String> types,
  Set<String> declared, {
  required bool nested,
}) {
  void note(String name, String type) {
    if (declared.contains(name)) return;
    // A typed use (plural, select) wins over a plain one.
    if (types[name] == null || types[name] == 'Object') types[name] = type;
  }

  while (i < m.length) {
    final c = m[i];
    if (c == '}' && nested) return i + 1;
    if (c != '{') {
      i++;
      continue;
    }
    final head = RegExp(r'\{\s*(\w+)\s*').matchAsPrefix(m, i);
    if (head == null) {
      i++;
      continue;
    }
    final name = head[1]!;
    i = head.end;
    if (i < m.length && m[i] == '}') {
      note(name, 'Object');
      i++;
      continue;
    }
    final kind = RegExp(r',\s*(\w+)\s*').matchAsPrefix(m, i);
    if (kind == null) continue;
    i = kind.end;
    final type = kind[1];
    if (type != 'plural' && type != 'select' && type != 'selectordinal') {
      note(name, 'Object');
      // Skip to the end of this placeholder.
      var depth = 1;
      while (i < m.length && depth > 0) {
        if (m[i] == '{') depth++;
        if (m[i] == '}') depth--;
        i++;
      }
      continue;
    }
    note(name, type == 'select' ? 'String' : 'num');
    // `, key {body} key {body} }`
    if (i < m.length && m[i] == ',') i++;
    while (i < m.length && m[i] != '}') {
      final key = RegExp(r'\s*(=\d+|\w+)\s*\{').matchAsPrefix(m, i);
      if (key == null) {
        i++;
        continue;
      }
      i = _scan(m, key.end, types, declared, nested: true);
    }
    if (i < m.length) i++; // the closing brace of the placeholder
  }
  return i;
}
