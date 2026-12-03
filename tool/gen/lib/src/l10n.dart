// gen-l10n: `flutter gen-l10n` of the pinned SDK, in an overlay with the
// package's pubspec and ARB files, configured by flags from the package's
// `l10n.gen.yaml` (the only place its options live).
//
// Not `l10n.yaml` (TL decision for T-0086, from the T-0088 migration plan):
// the next rules release runs gen-l10n inside Bazel for any member with an
// `l10n.yaml`, with no opt-out, and `flutter pub get` (`generate: true`)
// would rewrite the committed files from one. `--no-format`: the committed
// output is what the retired Bazel rule wrote, which never formatted
// (F-0023).

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import 'build_runner.dart' show GenError;
import 'workspace.dart';

/// The per-package options file.
const l10nOptionsFile = 'l10n.gen.yaml';

/// The keys `l10n.gen.yaml` may set (the `flutter gen-l10n` option names).
const _known = {
  'arb-dir',
  'template-arb-file',
  'output-localization-file',
  'output-class',
  'output-dir',
  'nullable-getter',
  'preferred-supported-locales',
  'header',
  'use-deferred-loading',
  'required-resource-attributes',
  'use-escaping',
  'relax-syntax',
  'use-named-parameters',
  'suppress-warnings',
};

/// `flutter gen-l10n` flags for the options in [yaml] (from [origin]).
List<String> l10nFlags(YamlMap yaml, String origin) {
  final flags = <String>[];
  for (final MapEntry(:key, :value) in yaml.entries) {
    if (!_known.contains(key)) {
      throw GenError('$origin: unknown gen-l10n option "$key"');
    }
    if (value is bool) {
      flags.add(value ? '--$key' : '--no-$key');
    } else if (value is YamlList) {
      flags.add('--$key=${value.join(',')}');
    } else {
      flags.add('--$key=$value');
    }
  }
  return [...flags, '--no-format', '--no-synthetic-package'];
}

/// Generates [pkg]'s localizations into the overlay [dir]; returns path
/// inside the package -> bytes.
Future<Map<String, List<int>>> generateL10n({
  required String root,
  required Package pkg,
  required String dir,
  required String flutter,
}) async {
  final src = p.join(root, pkg.dir);
  final origin = '${pkg.dir}/$l10nOptionsFile';
  final y = loadYaml(File(p.join(src, l10nOptionsFile)).readAsStringSync());
  if (y is! YamlMap) throw GenError('$origin: not a YAML map');
  final arbDir = '${y['arb-dir'] ?? 'lib/l10n'}';
  final outDir = '${y['output-dir'] ?? arbDir}';
  final d = Directory(dir);
  if (d.existsSync()) d.deleteSync(recursive: true);
  d.createSync(recursive: true);
  File(p.join(dir, 'pubspec.yaml')).writeAsStringSync(
    File(p.join(src, 'pubspec.yaml'))
        .readAsStringSync()
        .replaceFirst(RegExp(r'^resolution: workspace\n', multiLine: true), ''),
  );
  final arbs = Directory(p.join(src, arbDir));
  if (!arbs.existsSync()) throw GenError('$origin: no arb-dir $arbDir');
  Directory(p.join(dir, arbDir)).createSync(recursive: true);
  for (final f in arbs.listSync().whereType<File>()) {
    if (f.path.endsWith('.arb')) {
      f.copySync(p.join(dir, arbDir, p.basename(f.path)));
    }
  }
  final r = await Process.run(
    flutter,
    [
      'gen-l10n',
      ...l10nFlags(y, origin),
    ],
    workingDirectory: dir,
    environment: {'CI': 'true'},
  );
  if (r.exitCode != 0) {
    throw GenError(
      '${pkg.dir}: flutter gen-l10n failed (exit ${r.exitCode}):\n${r.stdout}${r.stderr}',
    );
  }
  final out = <String, List<int>>{};
  final o = Directory(p.join(dir, outDir));
  for (final f in o.listSync().whereType<File>()) {
    final rel = '$outDir/${p.basename(f.path)}';
    if (f.path.endsWith('.dart') && isGenerated(rel)) {
      out[rel] = f.readAsBytesSync();
    }
  }
  if (out.isEmpty) throw GenError('${pkg.dir}: flutter gen-l10n wrote nothing');
  return out;
}
