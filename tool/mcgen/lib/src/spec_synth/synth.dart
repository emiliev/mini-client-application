// `mcgen spec synth` (T-0087, P2-09 lite): a catalogue entry, its
// archetype's shape and a seed in, a complete `mcgen.yaml` out.
//
// Every name, string and example comes from the catalogue: the module's
// path and purpose, and the resource it reads (its nouns, its fields, its
// record titles). The seed varies what a spec may vary without changing what
// the module is: which records the scenarios use, the page size, optional
// scenarios and strings. The same entry and seed give the same bytes; the
// scenarios assert examples written in the spec (plan 02 C8), which the
// resource's fixture serves by construction (`mcgen fixtures`).

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/core/rng.dart';
import 'package:mcgen/src/fixtures/fixtures_gen.dart';
import 'package:mcgen/src/spec_synth/archetypes/db.dart';
import 'package:mcgen/src/spec_synth/archetypes/fw.dart';
import 'package:mcgen/src/spec_synth/archetypes/ix.dart';
import 'package:mcgen/src/spec_synth/archetypes/ld.dart';
import 'package:mcgen/src/spec_synth/archetypes/sc.dart';
import 'package:mcgen/src/spec_synth/archetypes/sr.dart';
import 'package:mcgen/src/spec_synth/archetypes/st.dart';
import 'package:mcgen/src/spec_synth/imported_names.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

/// Thrown for an entry `spec synth` cannot write a spec for.
class SynthError implements Exception {
  SynthError(this.message);

  final String message;

  @override
  String toString() => message;
}

/// One synthesised spec, plus what its module still needs by hand.
class SynthResult {
  SynthResult(
    this.text, {
    this.handWork = const [],
    this.ownedFiles = const {},
  });

  /// The `mcgen.yaml`.
  final String text;

  /// What a human still has to write before the module builds (IX engines).
  final List<String> handWork;

  /// Module-relative path -> content: owned first writes the archetype has
  /// no skeleton for (DB), written next to the spec and never again.
  final Map<String, String> ownedFiles;
}

/// The default seed of [module]: the global seed's stream for it, so a spec
/// re-synthesised without `--seed` is the same.
int defaultSeed(int globalSeed, String module) =>
    Rng.forModule(globalSeed: globalSeed, module: module, seedSalt: 0).seed;

/// Synthesises [m]'s spec with [seed].
SynthResult synthesise(Catalogue catalogue, CatalogueModule m, int seed) {
  if (!m.isFeature) {
    throw SynthError(
      '${m.id} ${m.module}: only features are synthesised (layer ${m.layer})',
    );
  }
  final ctx = SynthContext(
    catalogue,
    m,
    Rng.seeded(seed, path: m.module),
    seed,
  );
  return switch (m.archetype) {
    'LD' => synthListDetail(ctx),
    'SC' => synthSectionDetail(ctx),
    'SR' => synthSearch(ctx),
    'FW' => synthFormWizard(ctx),
    'DB' => synthDashboard(ctx),
    'ST' => synthSettings(ctx),
    'IX' => synthInteractive(ctx),
    _ => throw SynthError('${m.id}: unknown archetype ${m.archetype}'),
  };
}

/// What every archetype's synthesiser reads.
class SynthContext {
  SynthContext(this.catalogue, this.m, this.rng, this.seed);

  final Catalogue catalogue;
  final CatalogueModule m;
  final Rng rng;
  final int seed;

  String get module => m.module;

  /// `teams_list` -> `teamsList`, the l10n key prefix.
  String get camel => camelCase(module);

  /// `teams_list` -> `TeamsList`.
  String get pascal => pascalCase(module);

  String key(String suffix) => '$camel$suffix';

  /// The resource the hints name; an error when there is none.
  Resource get resource {
    final name = m.synth?.resource;
    if (name == null) {
      throw SynthError(
        '${m.id} ${m.module}: catalogue.yaml gives no synth.resource',
      );
    }
    final r = catalogue.resources[name]!;
    final entity = pascalCase(r.item.replaceAll(' ', '_'));
    final library = importedNameOwner(entity);
    if (library != null) {
      throw SynthError(
        '${m.id} ${m.module}: resource ${r.name}\'s entity `$entity` is also '
        'a name in $library, which the generated files import: rename the '
        'resource\'s item',
      );
    }
    return r;
  }

  FixtureNames get fixture => FixtureNames(resource);

  /// The screen title, from the hints, else the resource's plural.
  Bilingual get title =>
      m.synth?.title ?? Bilingual(capitalise(resource.items), resource.itemsDe);

  /// The spec's header comment.
  List<String> header(String what) => [
    'Synthesised by `mcgen spec synth` (T-0087) from tool/mcgen/catalogue.yaml',
    '${m.id}: ${m.purpose}',
    'Archetype ${m.archetype}${m.size == null ? '' : '/${m.size}'}, $what.',
    'Seed ${hex64(seed)}. Re-synthesise rather than edit by hand; hand work',
    'belongs in keep regions and owned files.',
  ];

  /// The spec's opening keys.
  Map<String, Object?> head(String archetype, String description) => {
    'schema': 'mcgen/1',
    'module': module,
    'tier': 'feature',
    'archetype': archetype,
    'ownership': 'mixed',
    'size_class': m.size,
    // Some templates write the description into a pubspec unquoted, so it
    // has no `: ` and no ` #` (YAML would read a map or a comment).
    'description': description.replaceAll(': ', ', ').replaceAll(' #', ' no. '),
  };
}

String capitalise(String s) =>
    s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

/// `Teams` -> `teams`, keeping acronyms.
String lower(String s) =>
    s.isEmpty ? s : '${s[0].toLowerCase()}${s.substring(1)}';

/// The YAML document of [spec] with [comment].
String render(Map<String, Object?> spec, List<String> comment) =>
    toYaml(spec, comment: comment);

/// A Dart single-quoted literal as a BDD step parameter: `{'Amber Brigade'}`.
String q(String s) => "{${dartString(s)}}";
