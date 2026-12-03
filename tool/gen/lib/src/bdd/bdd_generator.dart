/// Hermetic `.feature` -> `_test.dart` generation over bdd_widget_test 3.0.5's
/// parser and emitter (not its `Builder`).
///
/// Moved here unchanged from rules_dart queue patch 0003 (`dart/ext/bdd`,
/// T-0029) when the Bazel BDD action was retired (ADR-0019, T-0086); only the
/// doc comments changed. The output is byte for byte the action's.
///
/// The stock `FeatureBuilder` writes step stubs and hook files straight to
/// disk, outside the declared outputs, and reads `bdd_options.yaml` and
/// `pubspec.yaml` from the source tree. This generator reuses the same
/// `parseFeatureFile` / `StepFile` / `generateFeatureDart` code, so the
/// generated test is the stock dialect, but:
///
/// - it sees only the step files and step indexes it is given;
/// - a step with no definition is an error naming every missing step
///   (never a stub written on disk); `scaffold.dart` writes stubs instead;
/// - a local step with the name of a shared (indexed) one is an error;
/// - tags written above `Feature:` are moved onto every scenario (the "tag
///   pre-pass"), so they reach the test method's `tags:`; a library-level
///   `@Tags` is lost when the generated file is imported by an aggregator;
/// - `@skip` / `@wip` tags are refused;
/// - Gherkin data tables can be emitted against another `DataTable`
///   (`dataTableImport`), so tests need no runtime `bdd_widget_test`;
/// - the output is formatted at the package's language version.
library;

import 'dart:convert';

import 'package:bdd_widget_test/src/feature_generator.dart';
import 'package:bdd_widget_test/src/feature_model.dart';
import 'package:bdd_widget_test/src/feature_parser.dart';
import 'package:bdd_widget_test/src/generator_options.dart';
import 'package:bdd_widget_test/src/step_file.dart';
import 'package:bdd_widget_test/src/step_generator.dart';
import 'package:bdd_widget_test/src/util/common.dart';
import 'package:bdd_widget_test/src/util/constants.dart';
import 'package:dart_style/dart_style.dart';
import 'package:path/path.dart' as p;
import 'package:pub_semver/pub_semver.dart';

/// The placeholder import a shared step is generated with, rewritten to its
/// index URI afterwards (bdd_widget_test only knows file-path imports).
const _sharedPrefix = '@mc_shared_step/';

/// The suffix that marks a `--dep` as a step index (see `bdd_step_index`).
const stepIndexSuffix = '.bdd_steps.json';

/// Config keys this generator accepts: bdd_widget_test's `GeneratorOptions`
/// that need no file system, plus our own.
const _allowedConfigKeys = {
  'testMethodName',
  'testerType',
  'testerName',
  'customHeaders',
  'literalParameters',
  'stepFolderName',
  'dataTableImport',
  'forbiddenTags',
};

/// A generation failure meant for the user: the action prints it and fails.
class BddGenerationError implements Exception {
  /// A failure with the user-facing [message].
  BddGenerationError(this.message);

  /// What went wrong and how to fix it; printed as is.
  final String message;

  @override
  String toString() => message;
}

/// One staged file: its exec path and its path inside the package.
typedef StagedFile = ({String execPath, String asset});

/// Reads a step index (`{"import": "...", "steps": ["a.dart", ...]}`) into
/// file name -> import URI.
Map<String, String> parseStepIndex(String json, String origin) {
  final Object? decoded;
  try {
    decoded = jsonDecode(json);
  } on FormatException catch (e) {
    throw BddGenerationError('$origin: not JSON (${e.message}).');
  }
  if (decoded is! Map ||
      decoded['import'] is! String ||
      decoded['steps'] is! List ||
      (decoded['steps'] as List).any((s) => s is! String)) {
    throw BddGenerationError(
      '$origin: a step index needs "import" (a string) and "steps" (a list '
      'of file names).',
    );
  }
  final uri = decoded['import'] as String;
  return {for (final s in (decoded['steps'] as List)) s as String: uri};
}

/// Merges step indexes (origin -> JSON text) into file name -> import URI.
/// A step file listed by two indexes with different URIs is an error.
Map<String, String> mergeStepIndexes(Map<String, String> indexes) {
  final shared = <String, String>{};
  for (final MapEntry<String, String> index in indexes.entries) {
    for (final MapEntry<String, String> e in parseStepIndex(
      index.value,
      index.key,
    ).entries) {
      final String? previous = shared[e.key];
      if (previous != null && previous != e.value) {
        throw BddGenerationError(
          'step ${e.key} is in two step indexes: $previous and ${e.value}',
        );
      }
      shared[e.key] = e.value;
    }
  }
  return shared;
}

/// Decodes the `--config` JSON object.
Map<String, Object?> decodeConfig(String json) {
  final Object? decoded;
  try {
    decoded = jsonDecode(json);
  } on FormatException catch (e) {
    throw BddGenerationError('--config is not JSON (${e.message}).');
  }
  if (decoded is! Map) {
    throw BddGenerationError('--config must be a JSON object.');
  }
  return decoded.cast<String, Object?>();
}

/// Checks [config] and returns bdd_widget_test's options for it. Shared by
/// the generator and the scaffold, so both accept the same keys.
GeneratorOptions optionsFromConfig(Map<String, Object?> config, String origin) {
  final Iterable<String> unknown = config.keys.where(
    (k) => !_allowedConfigKeys.contains(k),
  );
  if (unknown.isNotEmpty) {
    throw BddGenerationError(
      '$origin: unsupported bdd config key(s) ${unknown.join(', ')}. '
      'Hooks, includes and externalSteps need files outside the declared '
      'inputs and outputs; supported: ${_allowedConfigKeys.join(', ')}.',
    );
  }
  for (final MapEntry<String, Object?>(:String key, :Object? value)
      in config.entries) {
    final bool ok = switch (key) {
      'literalParameters' => value is bool?,
      'customHeaders' || 'forbiddenTags' =>
        value == null || value is List && value.every((v) => v is String),
      _ => value is String?,
    };
    if (!ok) {
      throw BddGenerationError(
        '$origin: bdd config "$key" has the wrong type '
        '(${value.runtimeType}).',
      );
    }
  }
  final options = GeneratorOptions.fromMap({...config});
  final String folder = options.stepFolder;
  if (!folder.startsWith('./') && !folder.startsWith('../')) {
    throw BddGenerationError(
      '$origin: stepFolderName must be relative to the feature file '
      '("./step", "../step"); a folder relative to test/ is not supported.',
    );
  }
  return options;
}

/// Step files under [stepDir]: file name -> directory relative to
/// [featureDir], as bdd_widget_test's `getExistingStepSubfolders` reports
/// it. Two files with one name in different subfolders are an error (the
/// stock generator would silently pick one).
Map<String, String> localStepMap(
  Iterable<String> assets,
  String stepDir,
  String featureDir,
  String origin,
) {
  final local = <String, String>{};
  final where = <String, String>{};
  for (final asset in assets) {
    if (!p.posix.isWithin(stepDir, asset) || !asset.endsWith('.dart')) {
      continue;
    }
    final String name = p.posix.basename(asset);
    final String? previous = where[name];
    if (previous != null && previous != asset) {
      throw BddGenerationError(
        '$origin: two step files named $name: $previous and $asset. A step '
        'resolves by file name, so rename one.',
      );
    }
    where[name] = asset;
    local[name] = p.posix.relative(p.posix.dirname(asset), from: featureDir);
  }
  return local;
}

/// Generates the `_test.dart` for the feature at [inputAsset] (path inside
/// the package, e.g. `test/feature/x.feature`).
///
/// [localSteps] are the package's own step files (asset paths); only those
/// under the step folder next to the feature count. [sharedSteps] maps a
/// step file name to the URI that exports it.
String generateFeatureTest({
  required String input,
  required String inputAsset,
  required String package,
  required Iterable<String> localSteps,
  required Map<String, String> sharedSteps,
  Map<String, Object?> config = const {},
  String languageVersion = '3.0',
}) {
  final GeneratorOptions options = optionsFromConfig(config, inputAsset);
  final Set<String> forbidden = {
    for (final t in (config['forbiddenTags'] as List?) ?? const ['skip', 'wip'])
      '@$t',
  };

  final FeatureFileModel parsed;
  try {
    parsed = parseFeatureFile(
      input,
      uri: inputAsset,
      literalParameters: options.literalParameters,
    );
  } on FormatException catch (e) {
    throw BddGenerationError('$inputAsset: ${e.message}');
  }
  final FeatureFileModel model = _moveFeatureTagsOntoScenarios(parsed);

  final Set<String> badTags = model.allTagLines
      .where(forbidden.contains)
      .toSet();
  if (badTags.isNotEmpty) {
    throw BddGenerationError(
      '$inputAsset: forbidden tag(s) ${badTags.join(', ')}: a scenario is '
      'never skipped (test-integrity rule).',
    );
  }

  final String featureDir = p.posix.dirname(inputAsset);
  final String stepDir = p.posix.normalize(
    p.posix.join(featureDir, options.stepFolder),
  );
  final Map<String, String> local = localStepMap(
    localSteps,
    stepDir,
    featureDir,
    inputAsset,
  );

  final List<String> shadowed =
      local.keys.where(sharedSteps.containsKey).toList()..sort();
  if (shadowed.isNotEmpty) {
    throw BddGenerationError(
      '$inputAsset: local step(s) shadow shared steps of the same name:\n'
      '${shadowed.map((f) => '  ${p.posix.join(stepDir, f)} shadows ${sharedSteps[f]}').join('\n')}\n'
      'Delete the local step or rename it.',
    );
  }

  final String testerType = parseCustomTagValue(
    model.allTagLines,
    options.testerType,
    testerTypeTag,
  );
  final String testerName = parseCustomTagValue(
    model.allTagLines,
    options.testerName,
    testerNameTag,
  );

  final stepFiles = <StepFile>[];
  final missing = <String, String>{}; // file -> step text
  for (final Step step in model.allSteps) {
    final file = '${getStepFilename(step.text)}.dart';
    final bool isLocal = local.containsKey(file);
    final String? shared = sharedSteps[file];
    if (!isLocal && shared == null) {
      missing.putIfAbsent(file, () => step.text);
      continue;
    }
    final stepOptions = GeneratorOptions(
      testMethodName: options.testMethodName,
      stepFolderName: options.stepFolder,
      externalSteps: isLocal ? const [] : ['$_sharedPrefix$file'],
    );
    stepFiles.add(
      StepFile.create(
        featureDir,
        package,
        step,
        isLocal ? local : const {},
        stepOptions,
        testerType,
        testerName,
        null,
      ),
    );
  }
  if (missing.isNotEmpty) {
    final List<String> names = missing.keys.toList()..sort();
    throw BddGenerationError(
      '$inputAsset: ${names.length} step(s) have no definition:\n'
      '${names.map((f) => '  "${missing[f]}" -> ${p.posix.join(stepDir, f)} '
          '(${getStepMethodName(missing[f]!)})').join('\n')}\n'
      'Write them, or run the scaffold tool to create stubs; the build never '
      'writes into the source tree.',
    );
  }
  if (stepFiles.whereType<NewStepFile>().isNotEmpty) {
    // Defensive: every step was resolved above.
    throw BddGenerationError('$inputAsset: unresolved step files.');
  }

  String dart = generateFeatureDart(
    model,
    stepFiles,
    options.testMethodName,
    testerType,
    testerName,
    false,
    false,
    null,
    options,
  );
  dart = _rewriteImports(dart, sharedSteps, config['dataTableImport']);

  try {
    return _format(dart, languageVersion);
  } on FormatterException catch (e) {
    throw BddGenerationError(
      '$inputAsset: the generated test does not parse '
      '(${e.message()}):\n$dart',
    );
  }
}

/// Rewrites shared-step placeholder imports to their URIs (each once) and,
/// with [dataTableImport], bdd_widget_test's `DataTable` import.
String _rewriteImports(
  String dart,
  Map<String, String> sharedSteps,
  Object? dataTableImport,
) {
  final imports = <String>{};
  final out = <String>[];
  int? at;
  for (final String line in const LineSplitter().convert(dart)) {
    var l = line;
    if (l.startsWith("import '$_sharedPrefix")) {
      final String file = l.substring(
        "import '$_sharedPrefix".length,
        l.length - 2,
      );
      l = "import '${sharedSteps[file]}';";
    }
    if (dataTableImport is String &&
        l == "import 'package:bdd_widget_test/data_table.dart' as bdd;") {
      l = "import '$dataTableImport' as bdd;";
    }
    if (l.startsWith('import ')) {
      at ??= out.length;
      imports.add(l);
      continue;
    }
    // Blank lines between the stock import groups go; the sorted block
    // brings its own.
    if (l.isEmpty && at != null && out.length == at) {
      continue;
    }
    out.add(l);
  }
  if (at != null) {
    out.insertAll(at, [..._sortedImports(imports), '']);
  }
  return '${out.join('\n')}\n';
}

/// [imports] in `directives_ordering` order: `dart:`, then `package:`, then
/// relative, each sorted by URI, with a blank line between the groups.
List<String> _sortedImports(Iterable<String> imports) {
  String uri(String line) => line.substring(8, line.indexOf("'", 8));
  int group(String line) {
    final String u = uri(line);
    return u.startsWith('dart:')
        ? 0
        : u.startsWith('package:')
        ? 1
        : 2;
  }

  final List<String> sorted = imports.toList()
    ..sort((a, b) {
      final int g = group(a).compareTo(group(b));
      if (g != 0) return g;
      final int u = uri(a).compareTo(uri(b));
      return u != 0 ? u : a.compareTo(b);
    });
  final out = <String>[];
  for (var i = 0; i < sorted.length; i++) {
    if (i > 0 && group(sorted[i]) != group(sorted[i - 1])) {
      out.add('');
    }
    out.add(sorted[i]);
  }
  return out;
}

/// The tag pre-pass: file-level tags (except bdd_widget_test's own
/// `@name: value` tags) are added to every scenario, rules included.
FeatureFileModel _moveFeatureTagsOntoScenarios(FeatureFileModel model) {
  bool isOption(String t) => t.contains(':');
  final List<String> fileTags = model.tagLines
      .where((t) => !isOption(t))
      .toList();
  if (fileTags.isEmpty) {
    return model;
  }
  Scenario tagged(Scenario s) => Scenario(
    tagLines: {...fileTags, ...s.tagLines}.toList(),
    title: s.title,
    steps: s.steps,
    examples: s.examples,
  );
  return FeatureFileModel(
    header: model.header,
    tagLines: model.tagLines.where(isOption).toList(),
    features: [
      for (final f in model.features)
        Feature(
          title: f.title,
          background: f.background,
          after: f.after,
          scenarios: f.scenarios.map(tagged).toList(),
          rules: [
            for (final r in f.rules)
              Rule(
                title: r.title,
                background: r.background,
                scenarios: r.scenarios.map(tagged).toList(),
              ),
          ],
        ),
    ],
  );
}

/// The missing step stubs for [input], as (asset path, content), in the
/// stock bdd_widget_test stub format. Used by the scaffold tool only.
List<({String asset, String content})> missingStepStubs({
  required String input,
  required String inputAsset,
  required String package,
  required Iterable<String> localSteps,
  required Map<String, String> sharedSteps,
  Map<String, Object?> config = const {},
  String languageVersion = '3.0',
}) {
  optionsFromConfig(config, inputAsset);
  // A stub imports only flutter_test (and the DataTable), never the test
  // file's custom headers.
  final options = GeneratorOptions.fromMap(
    {...config}
      ..remove('dataTableImport')
      ..remove('forbiddenTags')
      ..remove('customHeaders'),
  );
  final FeatureFileModel model = parseFeatureFile(
    input,
    uri: inputAsset,
    literalParameters: options.literalParameters,
  );
  final String featureDir = p.posix.dirname(inputAsset);
  final String stepDir = p.posix.normalize(
    p.posix.join(featureDir, options.stepFolder),
  );
  final Set<String> have = localStepMap(
    localSteps,
    stepDir,
    featureDir,
    inputAsset,
  ).keys.toSet();
  final String testerType = parseCustomTagValue(
    model.allTagLines,
    options.testerType,
    testerTypeTag,
  );
  final String testerName = parseCustomTagValue(
    model.allTagLines,
    options.testerName,
    testerNameTag,
  );
  final stubs = <String, String>{};
  for (final Step step in model.allSteps) {
    final file = '${getStepFilename(step.text)}.dart';
    if (have.contains(file) || sharedSteps.containsKey(file)) {
      continue;
    }
    stubs.putIfAbsent(
      p.posix.join(stepDir, file),
      () => _format(
        _rewriteImports(
          generateStepDart(
            package,
            step.text,
            testerType,
            testerName,
            step.isDataTable,
            options,
          ),
          const {},
          config['dataTableImport'],
        ),
        languageVersion,
      ),
    );
  }
  return [for (final e in stubs.entries) (asset: e.key, content: e.value)];
}

String _format(String dart, String languageVersion) {
  final formatter = DartFormatter(
    languageVersion: Version.parse('$languageVersion.0'),
  );
  return formatter.format(dart);
}
