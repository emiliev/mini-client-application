// The dashboard synthesiser (T-0087): a page of independent sections, each
// one resource's first records in a carousel; a tap hands the record over to
// the app. The DB archetype has no skeleton (F-0076 section 5), so this
// synthesiser writes the owned first writes too, from the shape of
// tool/mcgen/test/fixtures/zz_db_a with its store-specific parts left out:
// the domain (plain models over `Dio`, no codegen), the section frame and
// one widget per section, the test env and the hand-over step.

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/emit/feature_dashboard/text.dart'
    show sortPackageImports;
import 'package:mcgen/src/fixtures/fixtures_gen.dart';
import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

/// How many records a section shows.
const sectionLimit = 8;

/// The pure (Flutter-free) files of a synthesised dashboard with [sections]
/// list sections, as its architecture test lists them: per section an id,
/// a bloc, its event and its state; plus the model, the analytics file, the
/// repository, the flow scope, the flow state, the navigator and the section
/// base. `profile_overview` (3 sections) has 19.
int dbPureFiles(int sections) => 4 * sections + 7;

class _Section {
  _Section(this.s, this.r);

  final SynthSection s;
  final Resource r;

  Nouns get n => Nouns(r);
  String get name => camelCase(s.name);

  /// The section's analytics and key name: the managed vocabulary's
  /// `wireName`, snake case (`continueReading` is `continue_reading`).
  String get wire => snakeCase(name);
  String get pascal => pascalCase(s.name);
  String get fetch => 'fetch$pascal';
  String get first => r.titles.first;
}

SynthResult synthDashboard(SynthContext c) {
  final hints = c.m.synth;
  final title = hints?.title;
  if (hints == null || title == null || hints.sections.length < 2) {
    throw SynthError(
      '${c.m.id}: a dashboard needs synth.title and two synth.sections or more',
    );
  }
  final sections = [
    for (final s in hints.sections)
      _Section(s, c.catalogue.resources[s.resource]!),
  ];
  for (final x in sections) {
    if (x.s.label.contains(',') || x.s.de.contains(',')) {
      throw SynthError(
        '${c.m.id}: section ${x.s.name}: a label has a comma, which `the sections are {..}` splits on',
      );
    }
    if (x.r.image == null) {
      throw SynthError(
        '${c.m.id}: section ${x.s.name}: resource ${x.r.name} has no image; a section card shows one',
      );
    }
  }
  final items = {for (final x in sections) x.n.pascal};
  if (items.length != sections.length) {
    throw SynthError('${c.m.id}: two sections over the same resource');
  }
  final rng = c.rng.fork('db');
  final prefix = c.pascal;
  final kc = camelCase(prefix);
  final page = title.en.toLowerCase().replaceAll(' ', '_');
  final pageWords = title.en.toLowerCase();
  final tapped = sections[rng.nextInt(sections.length)];
  final failing = sections[rng.nextInt(sections.length)];
  final empty = sections[rng.nextInt(sections.length)];
  final packages = {for (final x in sections) x.r.package}.toList()..sort();

  final strings = <Map<String, Object?>>[
    str(c.key('Title'), 'The page title.', title.en, title.de),
    {
      'key': c.key('SectionLoading'),
      'description':
          "Screen-reader label of a section's skeleton while it loads.",
      'placeholders': {
        'section': {'type': 'String'},
      },
      'text': {'en': 'Loading {section}', 'de': 'Wird geladen: {section}'},
    },
    for (final x in sections) ...[
      str(
        c.key(x.pascal),
        'Header of the ${x.s.label.toLowerCase()} section.',
        x.s.label,
        x.s.de,
      ),
      str(
        c.key('${x.pascal}Error'),
        "The ${x.s.label.toLowerCase()} section's error card title.",
        'The ${x.r.items} could not be loaded.',
        '${x.r.itemsDe} konnten nicht geladen werden.',
      ),
      str(
        c.key('${x.pascal}Empty'),
        'The ${x.s.label.toLowerCase()} section when there are none.',
        'No ${x.r.items} right now.',
        'Gerade keine ${x.r.itemsDe}.',
      ),
    ],
  ];

  String serves(_Section x, {bool emptied = false}) =>
      "the backend serves ${q(emptied ? FixtureNames(x.r).emptySet : FixtureNames(x.r).defaultSet)}";
  final labels = sections.map((x) => x.s.label).join(', ');
  final scenarios = <Map<String, Object?>>[
    {
      'id': 'MC-${c.module}-01',
      'title': 'The sections show in order, each from its own request',
      'tags': ['smoke'],
      'steps': [
        'When I open the $pageWords',
        'Then the sections are ${q(labels)}',
        for (final x in sections) 'And the ${q(x.wire)} section is ready',
        for (final x in sections)
          "And the backend received {1} requests for ${q('GET /v1/${x.r.path}')}",
      ],
    },
    {
      'id': 'MC-${c.module}-02',
      'title':
          'A failing section shows its own error and Retry recovers only it',
      'steps': [
        'Given the backend runs the scenario ${q('${failing.r.name}.server_error')}',
        'When I open the $pageWords',
        'Then only the ${q(failing.wire)} section shows an error',
        'And the section ${q(failing.wire)} was viewed {0} times',
        'When the backend recovers',
        'And I tap Retry in the ${q(failing.wire)} section',
        'Then the ${q(failing.wire)} section is ready',
        'And the section ${q(failing.wire)} was viewed {1} times',
      ],
    },
    {
      'id': 'MC-${c.module}-03',
      'title': 'A tap hands the ${tapped.r.item} over to the app, once',
      'steps': [
        'When I open the $pageWords',
        'And I tap ${q(tapped.first)} in the ${q(tapped.wire)} section twice in quick succession',
        'Then the app was asked to open ${tapped.r.item} {${tapped.r.idBase}} {1} times',
        'And the ${snakeCase(prefix).replaceAll('_', ' ')} tap was tracked with section ${q(tapped.wire)}, kind ${q(snakeCase(tapped.n.camel))} and id ${q('${tapped.r.idBase}')}',
      ],
    },
    {
      'id': 'MC-${c.module}-04',
      'title': 'In German the headers come from the German strings',
      'steps': [
        "Given the device locale is ${q('de')}",
        'When I open the $pageWords',
        'Then the sections are ${q(sections.map((x) => x.s.de).join(', '))}',
      ],
    },
  ];
  final emptyFeature = {
    'feature': '${c.module}_empty',
    'title': 'A section with nothing to show',
    'background': [
      for (final (i, x) in sections.indexed)
        '${i == 0 ? 'Given' : 'And'} ${serves(x, emptied: x == empty)}',
    ],
    'scenarios': [
      {
        'id': 'MC-${c.module}-05',
        'title': 'An empty section says so and the others still show',
        'steps': [
          'When I open the $pageWords',
          'Then the ${q(empty.wire)} section shows ${q('No ${empty.r.items} right now.')}',
          for (final x in sections)
            if (x != empty) 'And the ${q(x.wire)} section is ready',
        ],
      },
    ],
  };

  final spec = {
    ...c.head(
      'dashboard',
      '${c.m.purpose} (synthesised from the catalogue, sections ${sections.map((x) => x.s.name).join(', ')}).',
    ),
    'deps': [
      'dio',
      'mc_api_client',
      'mc_api_errors',
      'mc_ds_buttons',
      'mc_ds_cards',
      'mc_ds_layout', //
      'mc_ds_navigation',
      'mc_ds_theme',
      'mc_ds_tokens',
      'mc_l10n_core',
      'mc_media',
      'mc_prelude',
    ],
    'dev_deps': [
      ...{...packages, 'mc_fixtures_media', 'mc_mocked_backend', 'mocktail'},
    ]..sort(),
    'owned': [
      'lib/src/domain/model/${snakeCase(prefix)}.dart',
      'lib/src/domain/repository/**',
      'lib/src/presentation/widget/**',
      'test/feature/util/**',
    ],
    'keep': [for (final x in sections) '${x.name}.open'],
    'navigator': {
      'name': '${c.pascal}Navigator',
      'doc':
          'What ${c.module} needs from outside: intents in the feature\'s own\nlanguage, never routes (plan 01 §4.1). Only blocs call it.',
      'outbound': [for (final x in sections) 'open${x.n.pascal}(${x.n.id})'],
    },
    'l10n': {
      'locales': ['en', 'de', 'en_XA'],
      'strings': strings,
    },
    'bdd': [
      {
        'feature': c.module,
        'title': title.en,
        'description': Block(
          wrap(
            '${c.m.purpose}. Each section loads, fails and retries on its own, and a tap hands its item over to the app.',
          ),
        ),
        'background': [
          for (final (i, x) in sections.indexed)
            '${i == 0 ? 'Given' : 'And'} ${serves(x)}',
        ],
        'scenarios': scenarios,
      },
      emptyFeature,
    ],
    'options': {
      'prefix': prefix,
      'barrel': [for (final x in sections) x.n.id],
      'kinds': [for (final x in sections) x.n.camel],
      'screens': {'home': c.module},
      'ids': [
        for (final x in sections)
          {
            'name': x.n.id,
            'type': 'int',
            'doc': "A ${x.r.item}'s id in this feature's own vocabulary.",
          },
      ],
      'sections': [
        for (final x in sections)
          {
            'name': x.name,
            'item': x.n.pascal,
            'arg': x.n.camel,
            'fetch': x.fetch,
            'uses': ['navigator'],
            'open': Block(
              'if (startOpenGuard(${x.n.camel}.id.value)) {\n'
              '  tracker.itemTapped(\n'
              '    section,\n'
              '    ${prefix}ItemKind.${x.n.camel},\n'
              "    '\${${x.n.camel}.id.value}',\n"
              '  );\n'
              '  _navigator.open${x.n.pascal}(${x.n.camel}.id);\n'
              '}',
            ),
          },
      ],
      // The architecture test checks there are more pure files than
      // `min_pure`; the bound is the count less one, so a file that stops
      // being pure fails it (dbPureFiles).
      'tests': {
        'page': page,
        'tag_barrel': c.m.id,
        'min_pure': '${dbPureFiles(sections.length) - 1}',
      },
    },
  };
  return SynthResult(
    render(
      spec,
      c.header(
        '${sections.length} list sections over the catalogue resources; owned first writes from zz_db_a\'s shape',
      ),
    ),
    // The owned writes import the module itself next to `mc_*` packages: sort
    // each run of package imports (a module before `mc_` imports itself first;
    // wave 3, library_collection_stats).
    ownedFiles: {
      for (final e in _owned(c, sections, prefix, kc, packages).entries)
        e.key: e.key.endsWith('.dart') ? sortPackageImports(e.value) : e.value,
    },
  );
}

Map<String, String> _owned(
  SynthContext c,
  List<_Section> sections,
  String prefix,
  String kc,
  List<String> packages,
) {
  final mod = c.module;
  final modelFile = snakeCase(prefix);
  final l10nClass = '${c.pascal}L10n';
  final out = <String, String>{};

  out['lib/src/domain/model/$modelFile.dart'] = [
    ...[
      "import 'package:mc_media/mc_media.dart';",
      for (final x in sections)
        "import 'package:$mod/src/domain/model/${snakeCase(x.n.id)}.dart';",
    ]..sort(),
    '',
    '// What the sections show. Plain domain models: the wire shape is read',
    '// here, by hand (`fromJson`), so the module needs no JSON codegen.',
    for (final x in sections)
      '''

/// A ${x.r.item} as the ${x.name} section shows it.
final class ${x.n.pascal} {
  const ${x.n.pascal}({required this.id, required this.${x.r.title}, required this.${x.r.image}});

  /// One record of `GET /v1/${x.r.path}` (the backend's page envelope's
  /// `results`).
  factory ${x.n.pascal}.fromJson(Map<String, dynamic> json) => ${x.n.pascal}(
    id: ${x.n.id}(json['id'] as int),
    ${x.r.title}: json['${x.r.title}'] as String,
    ${x.r.image}: ApiImage.fromJson(json['${x.r.image}'] as Map<String, dynamic>),
  );

  final ${x.n.id} id;
  final String ${x.r.title};
  final ApiImage ${x.r.image};
}'''
          .trimRight(),
    '',
  ].join('\n');

  out['lib/src/domain/repository/${mod}_repository.dart'] =
      '''
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:$mod/src/domain/model/$modelFile.dart';

/// The sections as values, never exceptions: one method per section, each
/// its own request, so one failing never touches another. Stateless (Tide):
/// what the page shows lives in its blocs.
@injectable
class ${c.pascal}Repository {
  const ${c.pascal}Repository(this._dio);

  final Dio _dio;

  /// The first records of [path], mapped by [map].
  Future<Result<List<T>, ApiFailure>> _first<T>(
    String path,
    T Function(Map<String, dynamic> json) map,
  ) => apiCall(() async {
    final response = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: {'limit': $sectionLimit},
    );
    return [
      for (final json in response.data!['results'] as List<dynamic>)
        map(json as Map<String, dynamic>),
    ];
  });
${[for (final x in sections) '''

  /// The ${x.name} section: the first ${x.r.items} of `GET /v1/${x.r.path}`.
  Future<Result<List<${x.n.pascal}>, ApiFailure>> ${x.fetch}() =>
      _first('v1/${x.r.path}', ${x.n.pascal}.fromJson);'''].join()}
}
''';

  out['lib/src/presentation/widget/failure_message.dart'] = '''
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// What the user reads for a failed request, from the shared error copy.
/// The raw failure text goes to monitoring only (`McBloc`).
String failureMessage(ApiFailure failure, McL10nCoreL10n core) =>
    switch (failure) {
      ApiTimeout() => core.errorTimeout,
      ApiOffline() => core.errorNetwork,
      ApiServer() => core.errorServer,
      _ => core.errorGeneric,
    };
''';

  out['lib/src/presentation/widget/${modelFile}_section.dart'] = _frame
      .replaceAll('<<module>>', mod)
      .replaceAll('<<Prefix>>', prefix)
      .replaceAll('<<prefix_snake>>', modelFile)
      .replaceAll('<<kc>>', kc)
      .replaceAll('<<L10n>>', l10nClass);

  for (final x in sections) {
    out['lib/src/presentation/widget/${snakeCase(x.name)}_section.dart'] =
        _sectionWidget
            .replaceAll('<<module>>', mod)
            .replaceAll('<<Prefix>>', prefix)
            .replaceAll('<<prefix_snake>>', modelFile)
            .replaceAll('<<kc>>', kc)
            .replaceAll('<<Name>>', x.pascal)
            .replaceAll('<<name>>', x.name)
            .replaceAll('<<name_snake>>', snakeCase(x.name))
            .replaceAll('<<Item>>', x.n.pascal)
            .replaceAll('<<item>>', x.n.camel)
            .replaceAll('<<title>>', x.r.title)
            .replaceAll('<<image>>', x.r.image!)
            .replaceAll('<<camel>>', c.camel);
  }

  final fixtureImports = [
    for (final p in packages) "import 'package:$p/$p.dart';",
  ];
  final envImports = [
    "import 'package:flutter/material.dart';",
    "import 'package:flutter_test/flutter_test.dart';",
    "import 'package:mc_ds_media/mc_ds_media.dart';",
    "import 'package:mc_ds_navigation/mc_ds_navigation.dart';",
    "import 'package:mc_fixtures_media/mc_fixtures_media.dart';",
    "import 'package:mc_l10n_core/mc_l10n_core.dart';",
    "import 'package:mc_test_utils/mc_test_utils.dart';",
    "import 'package:mocktail/mocktail.dart';",
    "import 'package:$mod/$mod.dart';",
    ...fixtureImports,
  ]..sort();
  final stubs = [
    for (final x in sections)
      '''
  when(() => navigator.open${x.n.pascal}(any())).thenAnswer(
    (i) => navigatorCalls().add(
      '${x.n.camel} \${(i.positionalArguments.single as ${x.n.id}).value}',
    ),
  );''',
  ].join('\n');
  final fallbacks = [
    for (final x in sections) '  registerFallbackValue(const ${x.n.id}(0));',
  ].join('\n');
  final sets = {
    for (final x in sections) FixtureNames(x.r).packageSets,
  }.toList()..sort();
  out['test/feature/util/${mod}_env.dart'] = _env
      .replaceAll('<<imports>>', envImports.join('\n'))
      .replaceAll('<<module>>', mod)
      .replaceAll('<<Pascal>>', c.pascal)
      .replaceAll('<<camel>>', c.camel)
      .replaceAll('<<Prefix>>', prefix)
      .replaceAll('<<kc>>', kc)
      .replaceAll('<<stubs>>', stubs)
      .replaceAll('<<fallbacks>>', fallbacks)
      .replaceAll('<<sections>>', sections.map((x) => "'${x.wire}'").join(', '))
      .replaceAll(
        '<<register>>',
        [for (final s in sets) '  $s.forEach(McFixtureSets.register);']
            .join('\n'),
      );

  for (final x in sections) {
    final file = 'the_app_was_asked_to_open_${snakeCase(x.n.camel)}_times';
    out['test/feature/step/$file.dart'] =
        '''
import 'package:flutter_test/flutter_test.dart';

import '../util/${mod}_env.dart';

/// Usage: the app was asked to open ${x.r.item} {${x.r.idBase}} {1} times
///
/// `open${x.n.pascal}` was called exactly [count] times in all with that
/// ${x.r.item}, and with no other ${x.r.item}.
Future<void> theAppWasAskedToOpen${x.n.pascal}Times(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('${x.n.camel} '));
  expect(calls, List.filled(count, '${x.n.camel} \$id'), reason: '${x.r.items} opened');
}
''';
  }
  return out;
}

const _frame = r'''
import 'package:flutter/material.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_theme/mc_ds_theme.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:<<module>>/src/domain/model/<<prefix_snake>>_analytics.dart';
import 'package:<<module>>/src/l10n/<<module>>_l10n.dart';
import 'package:<<module>>/src/presentation/widget/failure_message.dart';

/// The keys of a section and of its parts, for tests and the e2e journey
/// (`<<module>>.<section>`, `.skeleton`, `.error`, `.empty`, `.content`).
ValueKey<String> sectionKey(<<Prefix>>Section section) =>
    ValueKey('<<module>>.${section.wireName}');

ValueKey<String> sectionPartKey(<<Prefix>>Section section, String part) =>
    ValueKey('<<module>>.${section.wireName}.$part');

/// One section of the page: its header, then whichever of its own states it
/// is in. Each section has its own skeleton, error card and empty line, so a
/// section that loads or fails never changes another.
class <<Prefix>>SectionFrame extends StatelessWidget {
  const <<Prefix>>SectionFrame({
    required this.section,
    required this.title,
    required this.child,
    super.key,
  });

  final <<Prefix>>Section section;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    key: sectionKey(section),
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      McSectionHeader(title: title),
      child,
    ],
  );
}

/// A section's skeleton while it loads: grey blocks of the content's shape,
/// announced once to a screen reader.
class SectionSkeleton extends StatelessWidget {
  const SectionSkeleton({
    required this.section,
    required this.label,
    required this.height,
    required this.itemWidth,
    super.key,
  });

  final <<Prefix>>Section section;

  /// "Loading teams", for a screen reader.
  final String label;

  final double height;

  /// The width of one block of the carousel.
  final double itemWidth;

  @override
  Widget build(BuildContext context) {
    final color = context.mcPalette.surfaceVariant;
    return Semantics(
      key: sectionPartKey(section, 'skeleton'),
      label: label,
      liveRegion: true,
      container: true,
      excludeSemantics: true,
      child: Padding(
        padding: McInsets.horizontal,
        child: SizedBox(
          height: height,
          child: ClipRect(
            child: OverflowBox(
              alignment: AlignmentDirectional.centerStart,
              maxWidth: double.infinity,
              child: Row(
                children: [
                  for (var i = 0; i < 4; i++) ...[
                    if (i > 0) const SizedBox(width: McSpacing.md),
                    SizedBox(
                      width: itemWidth,
                      height: height,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: McRadius.mdAll,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A section's own error card: what failed, why (the shared error copy) and
/// a Retry that reloads this section only.
class SectionError extends StatelessWidget {
  const SectionError({
    required this.section,
    required this.title,
    required this.error,
    required this.onRetry,
    super.key,
  });

  final <<Prefix>>Section section;
  final String title;
  final ApiFailure error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final core = McL10nCoreL10n.of(context);
    final p = context.mcPalette;
    final text = Theme.of(context).textTheme;
    return Padding(
      key: sectionPartKey(section, 'error'),
      padding: McInsets.horizontal,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: McRadius.mdAll,
          border: Border.all(color: p.error),
        ),
        child: Padding(
          padding: McInsets.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                liveRegion: true,
                child: Text(
                  title,
                  style: text.labelLarge?.copyWith(color: p.error),
                ),
              ),
              const McGap.xs(),
              Text(failureMessage(error, core), style: text.bodySmall),
              const McGap.sm(),
              McButton(
                label: core.commonRetry,
                variant: McButtonVariant.secondary,
                onPressed: onRetry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A section with nothing to show: one quiet line.
class SectionEmpty extends StatelessWidget {
  const SectionEmpty({required this.section, required this.message, super.key});

  final <<Prefix>>Section section;
  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    key: sectionPartKey(section, 'empty'),
    padding: McInsets.horizontal,
    child: Text(message, style: Theme.of(context).textTheme.bodyMedium),
  );
}

/// A horizontal carousel of [count] items [itemWidth] wide and [height]
/// tall (the height follows the text scale; see the callers).
class SectionCarousel extends StatelessWidget {
  const SectionCarousel({
    required this.section,
    required this.height,
    required this.itemWidth,
    required this.count,
    required this.itemBuilder,
    super.key,
  });

  final <<Prefix>>Section section;
  final double height;
  final double itemWidth;
  final int count;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) => SizedBox(
    key: sectionPartKey(section, 'content'),
    height: height,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: McInsets.horizontal,
      itemCount: count,
      separatorBuilder: (_, _) => const SizedBox(width: McSpacing.md),
      itemBuilder: (context, index) =>
          SizedBox(width: itemWidth, child: itemBuilder(context, index)),
    ),
  );
}

/// A shared shorthand for the feature's strings.
extension <<Prefix>>L10nContext on BuildContext {
  <<L10n>> get <<kc>>L10n => <<L10n>>.of(this);
}
''';

const _sectionWidget = r'''
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:<<module>>/src/domain/model/<<prefix_snake>>.dart';
import 'package:<<module>>/src/domain/model/<<prefix_snake>>_analytics.dart';
import 'package:<<module>>/src/presentation/bloc/<<name_snake>>_bloc.dart';
import 'package:<<module>>/src/presentation/widget/<<prefix_snake>>_section.dart';

/// The <<name>> section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class <<Name>>Section extends StatelessWidget {
  const <<Name>>Section({super.key});

  static const _section = <<Prefix>>Section.<<name>>;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.<<kc>>L10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return <<Prefix>>SectionFrame(
      section: _section,
      title: l10n.<<camel>><<Name>>,
      child: BlocBuilder<<<Name>>Bloc, <<Name>>State>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.<<camel>>SectionLoading(l10n.<<camel>><<Name>>),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.<<camel>><<Name>>Empty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.<<camel>><<Name>>Error,
            error: error,
            onRetry: () =>
                context.read<<<Name>>Bloc>().add(const <<Name>>Event.retry()),
          ),
          ready: (<<name>>) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: <<name>>.length,
            itemBuilder: (context, i) => _<<Item>>Card(<<item>>: <<name>>[i]),
          ),
        ),
      ),
    );
  }
}

class _<<Item>>Card extends StatelessWidget {
  const _<<Item>>Card({required this.<<item>>});

  final <<Item>> <<item>>;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('<<module>>.<<name>>.${<<item>>.id.value}'),
    title: <<item>>.<<title>>,
    image: <<item>>.<<image>>,
    onTap: () =>
        context.read<<<Name>>Bloc>().add(<<Name>>Event.open(<<item>>)),
  );
}
''';

const _env = r'''
<<imports>>

/// The app's side of the feature contract, doubled (plan 05 §3.5).
class Mock<<Pascal>>Navigator extends Mock implements <<Pascal>>Navigator {}

final Expando<Mock<<Pascal>>Navigator> _navigators = Expando(
  '<<module>> navigator',
);

/// The running test's navigator mock: one per test, keyed by its session, so
/// nothing leaks between scenarios. `void` methods need no stub.
Mock<<Pascal>>Navigator <<kc>>Navigator() =>
    _navigators[McTestSession.current] ??= _newNavigator();

/// Every hand-over the feature asked the app for, in order (`team 300000`):
/// counted in all, unlike mocktail's verify, which forgets what it already
/// verified.
List<String> navigatorCalls() => _calls[McTestSession.current] ??= [];
final Expando<List<String>> _calls = Expando('<<module>> navigator calls');

Mock<<Pascal>>Navigator _newNavigator() {
  final navigator = Mock<<Pascal>>Navigator();
<<stubs>>
  return navigator;
}

/// The test root, once per test (unless an earlier step made it).
Future<void> ensure<<Prefix>>Container() async {
  final session = McTestSession.current;
  if (!session.containerInitialized) {
    await McTestContainer.initialize(session);
  }
}

/// What every test host provides above a flow: the bundled-art resolver and
/// the fixture asset bundle (the app root does this in production).
Widget <<kc>>TestHost(Widget flow, {AssetBundle? bundle}) => McMediaScope(
  resolver: const BundledImageResolver(),
  child: DefaultAssetBundle(
    bundle: bundle ?? McFixtureAssetBundle(),
    child: flow,
  ),
);

/// The flow as the app builds it, over the session's navigator mock.
Widget <<kc>>FlowUnderTest() => <<Pascal>>Flow(navigator: <<kc>>Navigator());

// --- keys (plan 05 §3.5: steps find by key, never by a feature widget type)

const <<camel>>BodyKey = ValueKey<String>('<<module>>.body');

/// The sections, by the name a scenario uses, in page order.
const List<String> <<kc>>Sections = [<<sections>>];

ValueKey<String> sectionKey(String section) {
  expect(<<kc>>Sections, contains(section), reason: 'a <<module>> section');
  return ValueKey('<<module>>.$section');
}

ValueKey<String> sectionPartKey(String section, String part) =>
    ValueKey('${sectionKey(section).value}.$part');

/// The page's own vertical scrollable.
Finder <<kc>>BodyScrollable() => find
    .descendant(
      of: find.byKey(<<camel>>BodyKey),
      matching: find.byType(Scrollable),
    )
    .first;

/// Lets answers that are on their way land: zero-delay timers (Dio) and a
/// few frames, without settling (a refresh control or a hold may keep the
/// screen busy).
Future<void> letSectionsLand(WidgetTester tester) async {
  await tester.pump(Duration.zero);
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Back to the top of the page.
Future<void> scroll<<Prefix>>ToTop(WidgetTester tester) async {
  tester.state<ScrollableState>(<<kc>>BodyScrollable()).position.jumpTo(0);
  await tester.pump();
}

/// Scrolls the page from the top until [finder] is built and on screen (a
/// lazy list builds only what is near the screen, F-0040 fact 6).
Future<void> scroll<<Prefix>>UntilVisible(
  WidgetTester tester,
  Finder finder,
) async {
  await scroll<<Prefix>>ToTop(tester);
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: <<kc>>BodyScrollable(),
  );
  await tester.pump();
}

/// The section headers' titles from the top of the page to its end, in the
/// order they appear (collected while scrolling down).
Future<List<String>> sectionTitlesInOrder(WidgetTester tester) async {
  await scroll<<Prefix>>ToTop(tester);
  final titles = <String>[];
  final position = tester
      .state<ScrollableState>(<<kc>>BodyScrollable())
      .position;
  for (var step = 0; step < 50; step++) {
    final shown = [
      for (final element in find.byType(McSectionHeader).evaluate())
        (
          title: (element.widget as McSectionHeader).title,
          y: tester.getTopLeft(find.byWidget(element.widget)).dy,
        ),
    ]..sort((a, b) => a.y.compareTo(b.y));
    for (final header in shown) {
      if (!titles.contains(header.title)) {
        titles.add(header.title);
      }
    }
    if (position.pixels >= position.maxScrollExtent) {
      break;
    }
    position.jumpTo(
      (position.pixels + 300).clamp(0, position.maxScrollExtent),
    );
    await tester.pump();
  }
  await scroll<<Prefix>>ToTop(tester);
  return titles;
}

/// Scrolls the page to [section] (its header and the start of its content
/// on screen).
Future<void> scrollToSection(WidgetTester tester, String section) async {
  await letSectionsLand(tester);
  await scroll<<Prefix>>UntilVisible(tester, find.byKey(sectionKey(section)));
  await tester.ensureVisible(find.byKey(sectionKey(section)));
  await tester.pump();
}

/// The horizontal scrollable of [section]'s carousel.
Finder carouselScrollable(String section) => find
    .descendant(
      of: find.byKey(sectionPartKey(section, 'content')),
      matching: find.byType(Scrollable),
    )
    .first;

/// Scrolls the page to [section] and taps [target] inside it, [times]
/// times, [between] of fake time apart (zero: within one frame). An item of
/// the carousel is scrolled into view sideways.
Future<void> tapIn(
  WidgetTester tester,
  String section,
  Finder target, {
  int times = 1,
  Duration between = Duration.zero,
}) async {
  final scoped = find.descendant(
    of: find.byKey(sectionKey(section)),
    matching: target,
  );
  await scrollToSection(tester, section);
  if (scoped.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      scoped,
      120,
      scrollable: carouselScrollable(section),
    );
  }
  await tester.ensureVisible(scoped.first);
  await tester.pump();
  expect(scoped.hitTestable(), findsWidgets, reason: 'a tappable target');
  for (var i = 0; i < times; i++) {
    if (i > 0 && between > Duration.zero) {
      await tester.pump(between);
    }
    await tester.tap(scoped.hitTestable().first);
  }
  await mcSettle(tester);
}

/// Text with its non-breaking and narrow spaces as plain ones.
String plainSpaces(String text) =>
    text.replaceAll(RegExp('[  ]'), ' ');

/// The shared Retry label in the running test's locale (`mc_l10n_core`).
String retryLabel(WidgetTester tester) =>
    McL10nCoreL10n.of(tester.element(find.byType(Scaffold).first)).commonRetry;

/// Called once per suite by the BDD aggregator (`mc_bdd_tests(setup = ...)`).
void bddSetUpAll() {
  // `any()` for the navigator's argument types (ints at run time).
<<fallbacks>>
<<register>>
}
''';
