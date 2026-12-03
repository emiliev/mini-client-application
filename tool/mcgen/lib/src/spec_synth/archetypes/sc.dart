// The section-detail synthesiser (T-0087): one resource's page by id, with
// the favourite that signs in when needed. The shape of
// tool/mcgen/test/fixtures/zz_sc_plain and zz_sc_probe without a hand-over,
// which the SC templates and the skeleton's owned first writes cover with no
// hand-written file.

import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

SynthResult synthSectionDetail(SynthContext c) {
  final r = c.resource;
  final n = Nouns(r);
  final f = c.fixture;
  if (r.favouriteKind == null) {
    throw SynthError(
      '${c.m.id}: resource ${r.name} has no favourite_kind; a section-detail page has a favourite',
    );
  }
  final rng = c.rng.fork('sc');
  final titles = r.titles;
  final index = rng.nextInt(titles.length);
  final id = r.idBase + index;
  final shown = titles[index];
  final missing = r.idBase + titles.length + 1000 + rng.nextInt(9000);
  final email = rng.pick(const [
    'reader@mini-client.test',
    'collector@mini-client.test',
  ]);
  final title = c.title;
  final open = 'When I open ${n.item} {$id}';
  final scalarFields = [for (final x in r.fields) x];

  final strings = [
    str(
      c.key('Title'),
      'Title of the ${n.item} page before the ${n.item} has loaded.',
      title.en,
      title.de,
    ),
    str(
      c.key('Loading'),
      'Screen-reader label while the ${n.item} loads.',
      'Loading the ${n.item}',
      '${n.itemDe}: wird geladen',
    ),
    str(
      c.key('ErrorTitle'),
      'Title when the ${n.item} fails to load; the reason and Retry follow.',
      'The ${n.item} could not be loaded',
      '${n.itemDe} konnte nicht geladen werden',
    ),
    str(
      c.key('NotFoundTitle'),
      'Title when no ${n.item} has the requested id.',
      '${capitalise(n.item)} not found',
      '${n.itemDe} nicht gefunden',
    ),
    str(
      c.key('NotFoundMessage'),
      'Message below the not-found title.',
      'This ${n.item} does not exist.',
      'Das gibt es nicht.',
    ),
    str(
      c.key('FavouriteAdd'),
      'Favourite toggle while the ${n.item} is not a favourite.',
      'Add to favourites',
      'Zu Favoriten hinzufügen',
    ),
    str(
      c.key('FavouriteRemove'),
      'Favourite toggle while the ${n.item} is a favourite.',
      'Remove from favourites',
      'Aus Favoriten entfernen',
    ),
    str(
      c.key('FavouriteSaveFailed'),
      'Inline error below the toggle after a failed write.',
      'Your favourites could not be updated.',
      'Deine Favoriten konnten nicht aktualisiert werden.',
    ),
    str(
      c.key('FavouriteLoadFailed'),
      'Inline error below the toggle when reading the favourite failed.',
      'Your favourites could not be checked.',
      'Deine Favoriten konnten nicht geprüft werden.',
    ),
  ];

  final scenarios = [
    {
      'id': 'MC-${c.module}-01',
      'title': 'The page loads the ${n.item}',
      'tags': ['smoke'],
      'steps': [
        open,
        "Then the backend received ${q('GET /v1/${r.path}/$id')}",
        'And I see ${q(shown)}',
        "And I see ${q('Add to favourites')}",
      ],
    },
    {
      'id': 'MC-${c.module}-02',
      'title': 'An unknown ${n.item} says so',
      'steps': [
        'When I open ${n.item} {$missing}',
        'Then I see ${q('${capitalise(n.item)} not found')}',
      ],
    },
    {
      'id': 'MC-${c.module}-03',
      'title': 'A failed load offers Retry',
      'steps': [
        "Given the backend fails ${q('GET /v1/${r.path}/$id')} with ${q('server_error')}",
        open,
        'Then I see ${q('The ${n.item} could not be loaded')}',
        'When the backend recovers',
        "And I tap ${q('Retry')}",
        'Then I see ${q(shown)}',
      ],
    },
    {
      'id': 'MC-${c.module}-04',
      'title': 'A signed-in reader favourites the ${n.item}',
      'steps': [
        'Given I am signed in as ${q(email)}',
        open,
        "And I tap ${q('Add to favourites')}",
        "Then I see ${q('Remove from favourites')}",
        "And the favourite toggle shows ${q('Remove from favourites')} enabled and on",
        'And ${n.item} {$id} is a favourite of ${q(email)}',
        "And the app announced {1} change to ${q('favourites')}",
      ],
    },
    {
      'id': 'MC-${c.module}-05',
      'title': 'Backing out of sign-in changes nothing and sends nothing',
      'steps': [
        open,
        "And I tap ${q('Add to favourites')}",
        'And signing in is cancelled',
        "Then I see ${q('Add to favourites')}",
        'And the app was asked to sign in {1} time',
        "And the backend received {0} requests for ${q('* /v1/me/favourites/:kind/:id')}",
      ],
    },
    {
      'id': 'MC-${c.module}-06',
      'title': 'In German the toggle comes from the German strings',
      'steps': [
        "Given the device locale is ${q('de')}",
        open,
        "Then I see ${q('Zu Favoriten hinzufügen')}",
      ],
    },
    if (rng.chance(0.6))
      {
        'id': 'MC-${c.module}-07',
        'title': 'Two pages of the same ${n.item} agree on the favourite',
        'steps': [
          'Given I am signed in as ${q(email)}',
          'When I open ${n.item} {$id} on two pages',
          "And I tap ${q('Add to favourites')} on page {1}",
          "Then page {2} shows ${q('Remove from favourites')}",
        ],
      },
  ];

  final spec = {
    ...c.head(
      'section_detail',
      '${c.m.purpose} (synthesised from the catalogue, resource ${r.name}).',
    ),
    'dev_deps': ['mc_mocked_backend'],
    'entities': [
      {
        'name': n.pascal,
        'doc': 'A ${n.item} as this page shows it.',
        'fields': [
          {'name': 'id', 'type': n.id},
          {'name': r.title, 'type': 'String'},
          for (final x in scalarFields) {'name': x.name, 'type': x.type},
        ],
      },
      {
        ...dtoEntity(
          r,
          n,
          doc:
              'One ${n.item} as `GET /v1/${r.path}/:id` sends it (`mcgen fixtures`, resource ${r.name}), as the page reads it.',
          image: false,
        ),
      },
    ],
    'navigator': {
      'name': '${c.pascal}Navigator',
      'doc': 'What ${c.module} needs from outside.',
      'outbound': ['requestSignIn() -> bool'],
    },
    'l10n': {
      'locales': ['en', 'de', 'en_XA'],
      'strings': strings,
    },
    'bdd': [
      {
        'feature': c.module,
        'title': "A ${n.item}'s page",
        'description': Block(
          wrap(
            '${c.m.purpose}. Fans open one ${n.item}, see it and favourite it.',
          ),
        ),
        'background': [
          "Given the backend serves ${q(f.defaultSet)}",
          "And the backend serves ${q('identity.default')}",
        ],
        'scenarios': scenarios,
      },
    ],
    'options': {
      'item': n.item,
      'items': n.items,
      'prefix': c.pascal,
      'ids': [
        {'name': n.id, 'type': 'int'},
      ],
      'entity': n.pascal,
      'title': r.title,
      'item_path': 'v1/${r.path}/{id}',
      'favourite_kind': r.favouriteKind,
      'tests': {
        'fixture_sets': [f.defaultSet],
        'env': {
          'fixture_packages': r.package,
          'fixture_set_lists': f.packageSets,
          'sample_id': '$id',
        },
      },
    },
  };
  return SynthResult(
    render(
      spec,
      c.header('the shape of zz_sc_plain: a page by id and its favourite'),
    ),
  );
}
