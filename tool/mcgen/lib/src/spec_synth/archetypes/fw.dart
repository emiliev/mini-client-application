// The form/wizard synthesiser (T-0087): a signed-in user creates one record
// of a resource, one step per field and a review, with one POST, and the
// flow ends with the new record's id. The shape of
// tool/mcgen/test/fixtures/zz_fw_probe, which the FW templates and the
// skeleton's owned first writes cover with no hand-written file.

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

SynthResult synthFormWizard(SynthContext c) {
  final r = c.resource;
  final n = Nouns(r);
  final f = c.fixture;
  final create = r.create;
  if (create == null) {
    throw SynthError(
      '${c.m.id}: resource ${r.name} has no create; a form needs `POST /v1/me/${r.path}`',
    );
  }
  final wanted = c.m.synth?.fields ?? const <String>[];
  final fields = [
    for (final x in create.fields)
      if (wanted.isEmpty || wanted.contains(x.name)) x,
  ];
  if (fields.isEmpty || fields.first.name != create.fields.first.name) {
    throw SynthError(
      '${c.m.id}: synth.fields must start with ${create.fields.first.name}, the field the backend keeps unique',
    );
  }
  // The backend requires every create field: a form that leaves one out
  // could never submit.
  final missing = [
    for (final x in create.fields)
      if (!fields.contains(x)) x.name,
  ];
  if (missing.isNotEmpty) {
    throw SynthError(
      '${c.m.id}: synth.fields leaves out ${missing.join(', ')}, which `POST /v1/me/${r.path}` requires',
    );
  }
  final unknown = [
    for (final w in wanted)
      if (!create.fields.any((x) => x.name == w)) w,
  ];
  if (unknown.isNotEmpty) {
    throw SynthError(
      '${c.m.id}: synth.fields names ${unknown.join(', ')}, which resource ${r.name} cannot create',
    );
  }
  final rng = c.rng.fork('fw');
  final email = rng.pick(const [
    'reader@mini-client.test',
    'collector@mini-client.test',
  ]);
  final titles = r.titles;
  // The first field is unique: an example that is already a record's title
  // is refused as a duplicate, and the scenarios that submit it never end.
  final example = create.fields.first.example;
  if (titles.any((t) => t.toLowerCase() == example.toLowerCase())) {
    throw SynthError(
      '${c.m.id}: resource ${r.name}: the create example "$example" is already a record\'s ${r.title}; pick one the words cannot make',
    );
  }
  final taken = titles[rng.nextInt(titles.length)];
  final title = c.title;
  final post = 'POST /v1/me/${r.path}';
  final steps = fields.length + 1;
  final firstLabel = fields.first.label;
  final createLabel = 'Send ${n.item}';
  final openStep = 'When I open the ${n.item} flow';
  String k(String s) => c.key(s);
  String fp(String name) => pascalCase(name);

  final strings = <Map<String, Object?>>[
    str(k('Title'), 'App bar title of the form.', title.en, title.de),
    {
      'key': k('Step'),
      'description': 'The step indicator.',
      'placeholders': {
        'step': {'type': 'int'},
        'total': {'type': 'int'},
      },
      'text': {
        'en': 'Step {step} of {total}',
        'de': 'Schritt {step} von {total}',
      },
    },
    str(k('Back'), 'The Back button.', 'Back', 'Zurück'),
    str(k('Next'), 'The Next button.', 'Next', 'Weiter'),
    str(k('Create'), 'The submit button.', createLabel, '${n.itemDe} senden'),
    str(
      k('BlockedHint'),
      'Why the submit button is off.',
      'Fill in the form to continue.',
      'Fülle das Formular aus, um fortzufahren.',
    ),
    str(
      k('SessionEndedTitle'),
      'Title when the session ended while the form was open.',
      'You are no longer signed in as before',
      'Du bist nicht mehr wie zuvor angemeldet',
    ),
    str(
      k('SessionEndedMessage'),
      'Message below the session-ended title.',
      'The account changed, so nothing more was saved.',
      'Das Konto hat sich geändert, deshalb wurde nichts mehr gespeichert.',
    ),
    str(
      k('Saving'),
      'Screen-reader label while the save runs.',
      'Saving the ${n.item}',
      '${n.itemDe} wird gespeichert',
    ),
    for (final f in fields) ...[
      str(
        k('${fp(f.name)}Label'),
        'Label of the ${f.label.toLowerCase()} field.',
        f.label,
        f.labelDe,
      ),
      str(
        k('${fp(f.name)}Required'),
        'Error under an empty ${f.label.toLowerCase()}.',
        'Enter a ${f.label.toLowerCase()}.',
        'Gib etwas ein.',
      ),
      {
        'key': k('${fp(f.name)}TooLong'),
        'description':
            'Error under a ${f.label.toLowerCase()} that is too long.',
        'placeholders': {
          'max': {'type': 'int'},
        },
        'text': {
          'en': 'Use at most {max} characters.',
          'de': 'Verwende höchstens {max} Zeichen.',
        },
      },
      str(
        k('${fp(f.name)}Refused'),
        'Error under a ${f.label.toLowerCase()} the backend refused.',
        'This ${f.label.toLowerCase()} was not accepted.',
        'Das wurde nicht akzeptiert.',
      ),
    ],
  ];

  /// Enter every field, step by step, and reach the review.
  List<String> fillAll({String? first}) => [
    for (final (i, f) in fields.indexed) ...[
      'And I enter ${q(i == 0 && first != null ? first : f.example)} in the field ${q(f.label)}',
      "And I tap ${q('Next')}",
    ],
  ];

  final scenarios = [
    {
      'id': 'MC-${c.module}-01',
      'title': 'The first step opens with an empty ${firstLabel.toLowerCase()}',
      'tags': ['smoke'],
      'steps': [
        openStep,
        'Then I am on step {1}',
        'And I see ${q(title.en)}',
        "And the field ${q(firstLabel)} shows {''}",
      ],
    },
    {
      'id': 'MC-${c.module}-02',
      'title': 'An empty ${firstLabel.toLowerCase()} blocks the first step',
      'steps': [
        openStep,
        "And I tap ${q('Next')}",
        'Then the error ${q('Enter a ${firstLabel.toLowerCase()}.')} shows under the field ${q(firstLabel)}',
        'And I am on step {1}',
      ],
    },
    if (fields.length > 1)
      {
        'id': 'MC-${c.module}-03',
        'title': 'Back keeps what was entered',
        'steps': [
          openStep,
          'And I enter ${q(fields.first.example)} in the field ${q(firstLabel)}',
          "And I tap ${q('Next')}",
          'Then I am on step {2}',
          "When I tap ${q('Back')}",
          'Then I am on step {1}',
          'And the field ${q(firstLabel)} shows ${q(fields.first.example)}',
        ],
      },
    {
      'id': 'MC-${c.module}-04',
      'title': 'Finishing sends one request and ends with the new id',
      'steps': [
        openStep,
        ...fillAll(),
        'Then I am on step {$steps}',
        'And I see ${q('$firstLabel: ${fields.first.example}')}',
        'When I tap ${q(createLabel)}',
        'Then the backend received {1} requests for ${q(post)}',
        "And the flow completed with ${q('${create.idPrefix}-1')}",
      ],
    },
    {
      'id': 'MC-${c.module}-05',
      'title': 'A double tap on the last step sends one request',
      'steps': [
        openStep,
        ...fillAll(),
        'And I tap ${q(createLabel)} twice in quick succession',
        'Then the backend received {1} requests for ${q(post)}',
        "And the flow completed with ${q('${create.idPrefix}-1')}",
      ],
    },
    {
      'id': 'MC-${c.module}-06',
      'title':
          'A ${firstLabel.toLowerCase()} the backend refuses takes the wizard back to the first step',
      'steps': [
        openStep,
        ...fillAll(first: taken),
        'When I tap ${q(createLabel)}',
        'Then the backend answered ${q(post)} with {400}',
        'And I am on step {1}',
        'And the error ${q('This ${firstLabel.toLowerCase()} was not accepted.')} shows under the field ${q(firstLabel)}',
        'And the flow has not completed',
      ],
    },
    {
      'id': 'MC-${c.module}-07',
      'title':
          'A too long ${firstLabel.toLowerCase()} is refused before a request is spent on it',
      'steps': [
        openStep,
        'And I enter ${q('d' * (fields.first.max + 9))} in the field ${q(firstLabel)}',
        'Then the error ${q('Use at most ${fields.first.max} characters.')} shows under the field ${q(firstLabel)}',
      ],
    },
    {
      'id': 'MC-${c.module}-08',
      'title': 'A session that ends while the save runs hands out no result',
      'steps': [
        openStep,
        ...fillAll(),
        'Given the backend holds ${q(post)}',
        'And I tap ${q(createLabel)}',
        'And the app sends ${q(post)}',
        'And the session ends elsewhere',
        'And the backend releases ${q(post)}',
        "Then I see ${q('You are no longer signed in as before')}",
        'And the flow has not completed',
      ],
    },
  ];

  final pages = [
    for (var i = 0; i < steps; i++)
      {
        'name': i < fields.length ? camelCase(fields[i].name) : 'review',
        'widget': '${c.pascal}StepPage(step: $i)',
        'const': true,
        if (i > 0) 'when': 'state.step >= $i',
      },
  ];
  final spec = {
    ...c.head(
      'form_wizard',
      '${c.m.purpose} (synthesised from the catalogue, resource ${r.name}).',
    ),
    'deps': ['mc_api_client'],
    'dev_deps': {
      'mc_fixtures_identity',
      r.package,
      'mc_mocked_backend',
    }.toList()..sort(),
    'navigator': {
      'name': '${c.pascal}Navigator',
      'doc': Block(
        'What ${c.module} needs from outside. It has no outbound methods: the\nflow ends with its result (`${c.pascal}Flow.onComplete`).',
      ),
      'outbound': <String>[],
    },
    'l10n': {
      'locales': ['en', 'de', 'en_XA'],
      'strings': strings,
    },
    'bdd': [
      {
        'feature': c.module,
        'title': 'Create a ${n.item} in $steps steps',
        'description': Block(
          wrap(
            '${c.m.purpose}. A ${n.item} is created field by field and a review. The wizard keeps every value, sends one request and ends with the new ${n.item}\'s id.',
          ),
        ),
        'background': [
          "Given the backend serves ${q('identity.default')}",
          "And the backend serves ${q(f.defaultSet)}",
          'And I am signed in as ${q(email)}',
        ],
        'scenarios': scenarios,
        'outlines': <Object>[],
      },
    ],
    'options': {
      'pascal': c.pascal,
      'arb': 'block_placeholders',
      'types': {
        n.id: 'domain/model/${snakeCase(n.pascal)}_id.dart',
        '${c.pascal}StepPage': 'presentation/page/${c.module}_step_page.dart',
      },
      'barrel': [n.id],
      'flow': {
        'result': {'type': '${n.id}?', 'cast': 'result as ${n.id}?'},
        'state': 'const ${c.pascal}FlowState()',
        'pages': pages,
      },
      'flow_state': {
        'fields': [
          {
            'name': 'step',
            'type': 'int',
            'default': '0',
            'doc':
                'The deepest open step page (0 to ${steps - 1}). The bloc mirrors the wizard\'s step here.',
          },
        ],
      },
      'architecture': {'tag': c.m.id, 'pure_files_over': 8},
      'skeleton': {
        'noun': n.item,
        'result': {'name': n.id, 'file': '${snakeCase(n.pascal)}_id.dart'},
        'submit': {'path': 'v1/me/${r.path}'},
        'signed_in': email,
        'fixtures': ['identity.default', f.defaultSet],
        'steps': [
          for (final f in fields)
            {
              'id': camelCase(f.name),
              'fields': [
                {
                  'name': camelCase(f.name),
                  'label': f.label,
                  'required': true,
                  'max': f.max,
                  'trim': true,
                },
              ],
            },
          {'id': 'review'},
        ],
      },
    },
  };
  return SynthResult(
    render(
      spec,
      c.header(
        'the shape of zz_fw_probe: one step per field, a review, one POST',
      ),
    ),
  );
}
