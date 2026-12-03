// The list-detail synthesiser (T-0087): a paged grid of one resource with an
// in-flow preview whose one action hands the item over to the app. The
// shape of tool/mcgen/test/fixtures/zz_ld_probe, which the LD templates and
// their owned first writes cover with no hand-written file.

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

SynthResult synthListDetail(SynthContext c) {
  final r = c.resource;
  final n = Nouns(r);
  final f = c.fixture;
  if (r.image == null) {
    throw SynthError(
      '${c.m.id}: resource ${r.name} has no image; a list-detail grid shows one per item',
    );
  }
  final titles = r.titles;
  final rng = c.rng.fork('ld');
  final pageSize = rng.pick(const [20, 24]);
  if (titles.length < pageSize * 2 + 2) {
    throw SynthError(
      '${c.m.id}: resource ${r.name} has ${titles.length} records; a list needs ${pageSize * 2 + 2}',
    );
  }
  final first = titles[0];
  final tapped = titles[rng.nextInt(4)];
  final far = titles[pageSize + 1 + rng.nextInt(pageSize - 2)];
  final outline = rng.shuffled(titles.sublist(0, 4)).take(2).toList();
  final title = c.title;
  final listNoun = '${n.items} list';
  final openStep = 'When I open the $listNoun';

  final strings = [
    str(c.key('Title'), 'Title of the ${n.items} list.', title.en, title.de),
    str(
      c.key('Loading'),
      'Screen-reader label while the first page loads.',
      'Loading ${n.items}',
      '${n.itemsDe} werden geladen',
    ),
    str(
      c.key('EmptyTitle'),
      'Title of the empty list.',
      'No ${n.items} yet',
      'Noch keine ${n.itemsDe}',
    ),
    str(
      c.key('EmptyMessage'),
      'Message below the empty-list title.',
      'New ${n.items} will show up here.',
      'Neue ${n.itemsDe} erscheinen hier.',
    ),
    str(
      c.key('ErrorTitle'),
      'Title when the first page fails.',
      '${capitalise(n.items)} could not be loaded',
      '${n.itemsDe} konnten nicht geladen werden',
    ),
    str(
      c.key('LoadMoreFailed'),
      'Footer text when a later page fails.',
      'Could not load more ${n.items}.',
      'Weitere ${n.itemsDe} konnten nicht geladen werden.',
    ),
    str(
      c.key('PreviewOpenDetails'),
      "Button on the preview that opens the ${n.item}'s page.",
      'Open details',
      'Details öffnen',
    ),
    if (rng.chance(0.5))
      {
        'key': c.key('Shown'),
        'description':
            'How many ${n.items} the list holds (not shown yet; checks gen-l10n takes the plural).',
        'placeholders': {
          'count': {'type': 'int'},
        },
        'text': {
          'en':
              '{count, plural, =0{No ${n.items}} =1{One ${n.item}} other{{count} ${n.items}}}',
          'de':
              '{count, plural, =0{Keine ${n.itemsDe}} =1{${n.oneDe}} other{{count} ${n.itemsDe}}}',
        },
      },
  ];

  final scenarios = [
    {
      'id': 'MC-${c.module}-01',
      'title': 'The first page lists $pageSize ${n.items} in ${r.title} order',
      'tags': ['smoke'],
      'steps': [
        openStep,
        'Then I see ${q(title.en)}',
        "And the backend received ${q('GET /v1/${r.path}?offset=0&limit=$pageSize')}",
        'And I see the first {$pageSize} ${n.items} in ${r.title} order with their bundled art',
      ],
    },
    {
      'id': 'MC-${c.module}-02',
      'title': 'Scrolling loads the next page once',
      'steps': [
        openStep,
        'And I scroll the $listNoun until the next page loads',
        "Then the backend received {1} requests for ${q('GET /v1/${r.path}?offset=$pageSize&limit=$pageSize')}",
        'And the $listNoun shows {${pageSize * 2}} ${n.items}',
      ],
    },
    {
      'id': 'MC-${c.module}-03',
      'title': 'The preview hands over to the app exactly once',
      'steps': [
        openStep,
        'And I tap ${q(tapped)}',
        'Then I see the ${n.item} preview for ${q(tapped)}',
        "When I tap ${q('Open details')}",
        'Then the app was asked to open ${n.item} ${q(tapped)}',
      ],
    },
    {
      'id': 'MC-${c.module}-04',
      'title': 'Going back from the preview keeps the list where I left it',
      'steps': [
        openStep,
        'And I scroll the $listNoun until I see ${q(far)}',
        'And I tap ${q(far)}',
        'When I swipe back',
        "Then I don't see the ${n.item} preview",
        'And the $listNoun keeps its scroll position',
      ],
    },
    {
      'id': 'MC-${c.module}-05',
      'title': 'A failed first page offers Retry',
      'steps': [
        "Given the backend fails ${q('GET /v1/${r.path}')} with ${q('server_error')}",
        openStep,
        'Then I see ${q('${capitalise(n.items)} could not be loaded')}',
        'When the backend recovers',
        "And I tap ${q('Retry')}",
        'Then I see ${q(first)}',
      ],
    },
    {
      'id': 'MC-${c.module}-06',
      'title': 'In German the preview button comes from the German strings',
      'steps': [
        "Given the device locale is ${q('de')}",
        openStep,
        'And I tap ${q(tapped)}',
        "Then I see ${q('Details öffnen')}",
      ],
    },
  ];

  final spec = {
    ...c.head(
      'list_detail',
      '${c.m.purpose} (synthesised from the catalogue, resource ${r.name}).',
    ),
    'entities': [
      {
        'name': n.pascal,
        'fields': [
          {'name': 'id', 'type': n.id},
          {'name': r.title, 'type': 'String'},
          {'name': r.image!, 'type': 'ApiImage'},
        ],
      },
      dtoEntity(
        r,
        n,
        doc:
            'One ${n.item} as `GET /v1/${r.path}` sends it (`mcgen fixtures`, resource ${r.name}).',
      ),
      imageDtoEntity(n, r),
    ],
    'endpoints': [
      {
        'id': 'get${pascalCase(r.name)}',
        'method': 'GET',
        'path': 'v1/${r.path}',
        'returns': 'ApiPage<${n.dto}>',
        'query': [
          {'name': 'offset', 'type': 'int', 'default': 0},
          {'name': 'limit', 'type': 'int', 'default': pageSize},
        ],
      },
    ],
    'navigator': {
      'name': '${c.pascal}Navigator',
      'doc': 'What ${c.module} needs from outside.',
      'outbound': ['open${n.pascal}(${n.id})'],
    },
    'l10n': {
      'locales': ['en', 'de', 'en_XA'],
      'strings': strings,
    },
    'rules': [
      {
        'id': 'previewTitle',
        'kind': 'classifier',
        'doc': 'Tapping a ${n.item} previews that ${n.item}.',
        'examples': [
          for (final t in outline) {'tap': t, 'expect': t},
        ],
      },
    ],
    'bdd': [
      {
        'feature': c.module,
        'title': 'Browse ${n.items}',
        'description': Block(
          wrap(
            '${c.m.purpose}. Fans page through the ${n.items}, preview one and open it.',
          ),
        ),
        'background': "Given the backend serves ${q(f.defaultSet)}",
        'scenarios': scenarios,
        'outlines': [
          {
            'id': 'MC-${c.module}-08',
            'rule': 'previewTitle',
            'title': 'Tapping a ${n.item} previews that ${n.item}',
            'steps': [
              openStep,
              'And I tap {<tap>}',
              'Then I see the ${n.item} preview for {<expect>}',
            ],
          },
        ],
      },
      {
        'feature': '${c.module}_empty',
        'title': 'No ${n.items}',
        'scenarios': [
          {
            'id': 'MC-${c.module}-07',
            'title': 'An empty list says so',
            'steps': [
              "Given the backend serves ${q(f.emptySet)}",
              openStep,
              'Then I see ${q('No ${n.items} yet')}',
            ],
          },
        ],
      },
    ],
    'options': {
      'item': n.item,
      'items': n.items,
      'ids': [
        {'name': n.id, 'type': 'int'},
      ],
      'list': {
        'entity': n.pascal,
        'endpoint': 'get${pascalCase(r.name)}',
        'page_size': pageSize,
        'title': r.title,
        'image': r.image,
      },
      'mappers': [
        {'dto': n.dto, 'to': n.pascal},
        {
          'dto': n.imageDto,
          'to': 'ApiImage',
          'via': {'variant': 'ImageVariant.fromWire'},
        },
      ],
      'preview': {
        'actions': [
          {
            'event': 'openDetails',
            'calls': 'open${n.pascal}',
            'doc': '"Open details": hand over to the app.',
          },
        ],
      },
      'tests': {
        'fixture_sets': [f.defaultSet],
        'record': {'title': r.title, 'image': r.image},
        'env': {
          'fixture_packages': r.package,
          'fixture_set_lists': f.packageSets,
          'record_type': f.record,
          'records': f.records,
          'mock_domain': f.domain,
        },
      },
    },
  };
  return SynthResult(
    render(
      spec,
      c.header(
        'the shape of the zz_ld_probe: a paged grid, a preview, one hand-over',
      ),
    ),
  );
}

Map<String, Object?> imageDtoEntity(Nouns n, Resource r) => {
  'name': n.imageDto,
  'json': true,
  'doc': 'The ${r.image} as the backend sends it.',
  'fields': [
    {'name': 'path', 'type': 'String'},
    {'name': 'variant', 'type': 'String'},
  ],
};
