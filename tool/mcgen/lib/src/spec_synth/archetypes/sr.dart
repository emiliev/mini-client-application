// The search synthesiser (T-0087): a title-prefix search over one resource,
// paged, with a sort facet, recent searches and a hand-over of the tapped
// result. The shape of tool/mcgen/test/fixtures/zz_sr_probe, which the SR
// templates and the skeleton's owned first writes cover with no hand-written
// file.

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/emit/feature_list_detail/common.dart' show participle;
import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

SynthResult synthSearch(SynthContext c) {
  final r = c.resource;
  final n = Nouns(r);
  final f = c.fixture;
  if (r.image == null) {
    throw SynthError(
      '${c.m.id}: resource ${r.name} has no image; a search result tile shows one',
    );
  }
  final rng = c.rng.fork('sr');
  final titles = r.titles;
  // The query is a two-letter start shared by the most first words, so it
  // matches more records than a page holds: the first page fills the screen
  // and only a scroll loads the next.
  // The start is taken from a first word's first token (`A bold` gives
  // nothing: a query never holds a space), and needs two letters.
  final counts = <String, int>{};
  for (final w in r.words[0]) {
    final token = w.split(RegExp(r'\s+')).first;
    if (token.length < 2) continue;
    final k = token.substring(0, 2).toLowerCase();
    counts[k] = (counts[k] ?? 0) + 1;
  }
  if (counts.isEmpty) {
    throw SynthError(
      '${c.m.id}: resource ${r.name}: no first word starts with a token of two letters or more, so a search has no query',
    );
  }
  final best = counts.values.reduce((a, b) => a > b ? a : b);
  final candidates = [
    for (final e in counts.entries)
      if (e.value == best) e.key,
  ]..sort();
  final query = candidates[rng.nextInt(candidates.length)];
  final matches = [
    for (final t in titles)
      if (t.toLowerCase().startsWith(query)) t,
  ];
  final pageSize = rng.pick(const [20, 24]);
  if (matches.length <= pageSize) {
    throw SynthError(
      '${c.m.id}: resource ${r.name}: "$query" matches ${matches.length} records; a search needs more than $pageSize, so give some first words a common start',
    );
  }
  final first = matches.first;
  final tapped = matches[rng.nextInt(matches.length.clamp(1, 3))];
  final t = r.title;
  final tPascal = pascalCase(t);
  final asc = '${t}Ascending';
  final desc = '${t}Descending';
  final title = c.title;
  final get = 'GET /v1/${r.path}';
  String url(String order, int offset) =>
      '$get?${f.prefixParam}=$query&orderBy=$order&offset=$offset&limit=$pageSize';

  final strings = [
    str(c.key('Title'), 'Title of the search page.', title.en, title.de),
    str(
      c.key('FieldLabel'),
      'Placeholder and accessible name of the search field.',
      'Search ${n.items} by $t',
      '${n.itemsDe} suchen',
    ),
    str(
      c.key('ClearQuery'),
      'Accessible name of the button that empties the search field.',
      'Clear search',
      'Suche löschen',
    ),
    str(
      c.key('SortLabel'),
      'Accessible name of the group of sort chips.',
      'Sort by',
      'Sortieren nach',
    ),
    str(
      c.key('Sort${pascalCase(asc)}'),
      'Sort chip: by $t, A to Z.',
      '$tPascal A–Z',
      'A–Z',
    ),
    str(
      c.key('Sort${pascalCase(desc)}'),
      'Sort chip: by $t, Z to A.',
      '$tPascal Z–A',
      'Z–A',
    ),
    str(
      c.key('Searching'),
      'Screen-reader label while a search is in flight.',
      'Searching',
      'Suche läuft',
    ),
    str(
      c.key('EmptyTitle'),
      'Title when a search found nothing.',
      'No ${n.items} found',
      'Keine ${n.itemsDe} gefunden',
    ),
    {
      'key': c.key('EmptyMessage'),
      'description': 'Message below the no-results title.',
      'placeholders': {
        'query': {'type': 'String'},
      },
      'text': {
        'en': 'No ${n.item}’s $t starts with “{query}”. Check the spelling.',
        'de': 'Nichts beginnt mit „{query}“. Prüfe die Schreibweise.',
      },
    },
    str(
      c.key('ErrorTitle'),
      'Title when the first page of a search fails.',
      'The search failed',
      'Die Suche ist fehlgeschlagen',
    ),
    str(
      c.key('LoadMoreFailed'),
      'Footer text when a later page fails; Retry follows.',
      'Could not load more ${n.items}.',
      'Weitere ${n.itemsDe} konnten nicht geladen werden.',
    ),
    str(
      c.key('Loading'),
      'Screen-reader label while the first page loads.',
      'Loading ${n.items}',
      '${n.itemsDe} werden geladen',
    ),
    str(
      c.key('Recent'),
      'Section title above the recent searches.',
      'Recent searches',
      'Letzte Suchen',
    ),
    str(
      c.key('ClearRecent'),
      'Action beside the recent searches: forgets them all.',
      'Clear',
      'Löschen',
    ),
    str(
      c.key('ClearFailed'),
      'Inline error below the recent searches after Clear failed.',
      'Your recent searches could not be cleared. Please try again.',
      'Deine letzten Suchen konnten nicht gelöscht werden. Bitte versuche es erneut.',
    ),
    str(
      c.key('NoRecent'),
      'Shown instead of the recent searches when there are none.',
      'Search for ${n.items} by the start of their $t.',
      'Suche ${n.itemsDe} nach dem Anfang des Namens.',
    ),
  ];

  final scenarios = [
    {
      'id': 'MC-${c.module}-01',
      'title': 'Typing a prefix shows the matching ${n.items} in $t order',
      'tags': ['smoke'],
      'steps': [
        'When I open the search',
        'And I type ${q(query)}',
        'Then the backend received {1} requests for ${q(get)}',
        'And the backend received ${q(url(t, 0))}',
        'And I see ${q(first)}',
        'And the sort ${q('$tPascal A–Z')} is chosen',
      ],
    },
    {
      'id': 'MC-${c.module}-02',
      'title': 'A prefix nothing matches shows the empty state',
      'steps': [
        'When I open the search',
        "And I type ${q('zzzz')}",
        'Then I see ${q('No ${n.items} found')}',
        'And I see ${q('No ${n.item}’s $t starts with “zzzz”. Check the spelling.')}',
      ],
    },
    {
      'id': 'MC-${c.module}-03',
      'title': 'A failed search explains the problem and retries',
      'steps': [
        "Given the backend fails ${q(get)} with ${q('server_error')}",
        'When I open the search',
        'And I type ${q(query)}',
        "Then I see ${q('The search failed')}",
        'When the backend recovers',
        "And I tap ${q('Retry')}",
        'Then I see ${q(first)}',
      ],
    },
    {
      'id': 'MC-${c.module}-04',
      'title': 'Scrolling to the end of the first page loads the second once',
      'steps': [
        'When I open the search',
        'And I type ${q(query)}',
        'And I scroll the results until the next page loads',
        'Then the backend received {1} requests for ${q(url(t, pageSize))}',
      ],
    },
    {
      'id': 'MC-${c.module}-05',
      'title': 'A sort chip searches the same query again from the first page',
      'steps': [
        'When I open the search',
        'And I type ${q(query)}',
        'And I tap the sort chip ${q('$tPascal Z–A')}',
        'Then the backend received {1} requests for ${q(url('-$t', 0))}',
        'And the sort ${q('$tPascal Z–A')} is chosen',
      ],
    },
    {
      'id': 'MC-${c.module}-06',
      'title': 'The recent searches keep what was found, and the facets wait for a query',
      'steps': [
        'When I open the search',
        'And I search for each of ${q(query)}',
        'And the app finishes writing to storage',
        'And I open the search again',
        'Then the recent searches are ${q(query)}',
        'And the facets are not shown',
      ],
    },
    {
      'id': 'MC-${c.module}-07',
      'title': 'A double tap on a result hands it over once',
      'steps': [
        'When I open the search',
        'And I type ${q(query)}',
        'And I tap the result ${q(tapped)} twice in quick succession',
        'Then the app was asked to open ${n.item} ${q(tapped)}',
      ],
    },
    {
      'id': 'MC-${c.module}-08',
      'title': 'A one-letter query sends nothing and shows the recent searches',
      'steps': [
        'When I open the search',
        'And I type ${q(query.substring(0, 1))}',
        'Then the backend received {0} requests for ${q(get)}',
        'And the facets are not shown',
      ],
    },
  ];

  final sortType = '${n.pascal}Sort';
  final spec = {
    ...c.head(
      'search',
      '${c.m.purpose} (synthesised from the catalogue, resource ${r.name}).',
    ),
    'navigator': {
      'name': '${c.pascal}Navigator',
      'doc': 'What ${c.module} needs from outside.',
      'outbound': ['open${n.pascal}(${n.id})'],
    },
    'l10n': {
      'locales': ['en', 'de', 'en_XA'],
      'strings': strings,
    },
    'bdd': [
      {
        'feature': c.module,
        'title': 'Search ${n.items} by $t',
        'description': Block(
          wrap(
            '${c.m.purpose}. Fans type the start of a $t and see the ${n.items} that match, in $t order, page by page, and open one.',
          ),
        ),
        'background': "Given the backend serves ${q(f.defaultSet)}",
        'scenarios': scenarios,
      },
    ],
    'options': {
      'mode': 'paged',
      'query': {'min_length': 2},
      'item': n.item,
      'items': n.items,
      'ids': [
        {
          'name': n.id,
          'type': 'int',
          'doc': "A ${n.item}'s id in this feature's own vocabulary.",
        },
      ],
      'files': {
        'entity': '${snakeCase(n.pascal)}.dart',
        'facets': '${snakeCase(n.pascal)}_facets.dart',
        'tile': '${snakeCase(n.pascal)}_result_tile.dart',
        'empty_message': 'empty_search_message.dart',
        'facets_view': 'search_facets.dart',
      },
      'names': {
        'facets': '${n.pascal}Facets',
        'query': '${pascalCase(r.name)}SearchQuery',
        'sort': sortType,
        'tile': '${n.pascal}ResultTile',
        'tile_arg': n.camel,
        'facets_view': 'SearchFacets',
      },
      'results': {
        'entity': n.pascal,
        'page_size': pageSize,
        'page_size_const': '${camelCase(r.name)}SearchPageSize',
        'open': 'open${n.pascal}',
        'empty_message': 'emptySearchMessage(l10n, query)',
      },
      'facets': [
        {
          'name': 'sort',
          'type': sortType,
          'event': 'sortChanged',
          'doc': 'A sort chip was chosen.',
        },
      ],
      'tests': {
        'lookup.open${n.pascal}': '${n.camel}${participle(t)}',
        'result_arg': t,
      },
      'tags': {'architecture': c.m.id, 'flow_scope': c.m.id},
      'skeleton': {
        'path': 'v1/${r.path}',
        'prefix_param': f.prefixParam,
        'title': t,
        'image': r.image,
        'image_dto': n.imageDto,
        'record': f.record,
        'records': f.records,
        'fixture_package': r.package,
        'domain': f.domain,
        'fixture_sets': f.packageSets,
        'fixture_set': f.defaultSet,
        'example_query': query,
        'example_title': first,
        'sorts': [
          {'name': asc, 'wire': t},
          {'name': desc, 'wire': '-$t'},
        ],
      },
    },
  };
  return SynthResult(
    render(
      spec,
      c.header(
        'the shape of zz_sr_probe: a paged prefix search with a sort facet',
      ),
    ),
  );
}
