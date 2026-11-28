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
  if (File(p.join(dir, 'l10n.yaml')).existsSync()) {
    final stub = l10nStub(dir);
    if (stub != null) _write(p.join(dir, stub.$1), stub.$2);
  }
}

void _write(String path, String text) {
  File(path)
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(text);
}

/// The gen-l10n class of the package at [dir] (its `l10n.yaml` and ARBs), as
/// a stand-in: (relative output path, text), or null when the yaml names no
/// output.
(String, String)? l10nStub(String dir) {
  final yaml = loadYaml(File(p.join(dir, 'l10n.yaml')).readAsStringSync());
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
    final placeholders = meta is Map && meta['placeholders'] is Map
        ? (meta['placeholders']! as Map).cast<String, Object?>()
        : const <String, Object?>{};
    // gen-l10n orders the parameters by their first use in the message.
    final order = <String>[];
    for (final m in RegExp(r'\{(\w+)').allMatches(message)) {
      final n = m[1]!;
      if (placeholders.containsKey(n) && !order.contains(n)) order.add(n);
    }
    for (final n in placeholders.keys) {
      if (!order.contains(n)) order.add(n);
    }
    if (order.isEmpty) {
      members.writeln('  String get ${e.key};');
    } else {
      final params = [
        for (final n in order) '${_type(placeholders[n])} $n',
      ].join(', ');
      members.writeln('  String ${e.key}($params);');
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
