// The settings synthesiser (T-0087): one settings page over the skeleton's
// two kinds. `choices`: the app-wide appearance's choices (theme mode,
// density, reduce motion), applied at once. `index`: rows that each open
// another page through the navigator. The shapes of
// tool/mcgen/test/fixtures/zz_st_choices and zz_st_index, which the ST
// templates and the skeleton's owned first writes cover with no
// hand-written file.

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

/// The appearance vocabulary the choices skeleton knows, with its labels.
const _choices = {
  'theme_mode': (
    header: ('Theme', 'Design'),
    options: {
      'system': ('System', 'System'),
      'light': ('Light', 'Hell'),
      'dark': ('Dark', 'Dunkel'),
    },
  ),
  'density': (
    header: ('Density', 'Dichte'),
    options: {
      'comfortable': ('Comfortable', 'Großzügig'),
      'compact': ('Compact', 'Kompakt'),
    },
  ),
  'reduce_motion': (
    header: ('Motion', 'Bewegung'),
    options: <String, (String, String)>{},
  ),
};

SynthResult synthSettings(SynthContext c) {
  final hints = c.m.synth;
  final kind = hints?.kind;
  final title = hints?.title;
  if (title == null || (kind != 'choices' && kind != 'index')) {
    throw SynthError(
      '${c.m.id}: a settings page needs synth.kind (choices or index) and synth.title',
    );
  }
  final rng = c.rng.fork('st');
  final noun = title.en.toLowerCase();
  final openStep = 'I open the $noun';
  final pageWidget = '${c.pascal}Page';
  final strings = <Map<String, Object?>>[
    str(c.key('Title'), 'The page title.', title.en, title.de),
  ];
  final scenarios = <Map<String, Object?>>[];
  final Map<String, Object?> navigator;
  final Map<String, Object?> skeleton;
  final List<Object?> background;

  if (kind == 'choices') {
    final picked = hints!.choices;
    for (final ch in picked) {
      if (!_choices.containsKey(ch)) {
        throw SynthError(
          '${c.m.id}: synth.choices: "$ch" is not one of ${_choices.keys.join(', ')}',
        );
      }
    }
    for (final ch in picked) {
      final v = _choices[ch]!;
      final infix = ch == 'reduce_motion'
          ? 'ReduceMotion'
          : pascalCase(ch == 'theme_mode' ? 'theme' : ch);
      strings.add(
        str(
          c.key('${infix}Header'),
          'Header of the ${ch.replaceAll('_', ' ')} choice.',
          v.header.$1,
          v.header.$2,
        ),
      );
      if (ch == 'reduce_motion') {
        strings.add(
          str(
            c.key('ReduceMotion'),
            'The reduce motion switch.',
            'Reduce motion',
            'Bewegung reduzieren',
          ),
        );
      }
      v.options.forEach((wire, label) {
        strings.add(
          str(
            c.key('$infix${pascalCase(wire)}'),
            '${v.header.$1} - $wire.',
            label.$1,
            label.$2,
          ),
        );
      });
    }
    final withOptions = [
      for (final ch in picked)
        if (_choices[ch]!.options.isNotEmpty) ch,
    ];
    final defaults = {'theme_mode': 'System', 'density': 'Comfortable'};
    final changed = {
      'theme_mode': ('Dark', 'dark'),
      'density': ('Compact', 'compact'),
    };
    final germanDefault = {'theme_mode': 'System', 'density': 'Großzügig'};
    scenarios
      ..add({
        'id': 'MC-${c.module}-01',
        'title': 'With the defaults, nothing is changed and nobody was asked to sign in',
        'tags': ['smoke'],
        'steps': [
          'When $openStep',
          'Then I see ${q(title.en)}',
          for (final ch in withOptions)
            'And the ${ch.replaceAll('_', ' ')} is ${q(defaults[ch]!)}',
          if (picked.contains('reduce_motion'))
            "And I see ${q('Reduce motion')}",
          'And the app was asked to sign in {0} time',
        ],
      })
      ..add({
        'id': 'MC-${c.module}-02',
        'title': 'A choice applies app-wide and the page shows it',
        'steps': [
          'When $openStep',
          for (final ch in withOptions)
            'And I choose the ${ch.replaceAll('_', ' ')} ${q(changed[ch]!.$1)}',
          for (final ch in withOptions)
            'Then the ${ch.replaceAll('_', ' ')} is ${q(changed[ch]!.$1)}',
          for (final ch in withOptions)
            'And the app uses the ${ch.replaceAll('_', ' ')} ${q(changed[ch]!.$2)}',
        ],
      })
      ..add({
        'id': 'MC-${c.module}-03',
        'title': 'In German the labels come from the German strings',
        'steps': [
          "Given the device locale is ${q('de')}",
          'When $openStep',
          'Then I see ${q(title.de)}',
          for (final ch in withOptions)
            'And the ${ch.replaceAll('_', ' ')} is ${q(germanDefault[ch]!)}',
        ],
      });
    if (rng.chance(0.7)) {
      scenarios.add({
        'id': 'MC-${c.module}-04',
        'title':
            'Someone who signs in elsewhere changes nothing the page asked for',
        'steps': [
          'When $openStep',
          "And ${q('reader@mini-client.test')} signs in elsewhere",
          'Then I see ${q(title.en)}',
          'And the app was asked to sign in {0} time',
        ],
      });
    }
    if (withOptions.isEmpty) {
      throw SynthError(
        '${c.m.id}: synth.choices needs theme_mode or density: reduce_motion alone has no step',
      );
    }
    navigator = {
      'name': '${c.pascal}Navigator',
      'doc': 'What ${c.module} needs from outside.',
      'outbound': ['requestSignIn() -> bool'],
    };
    skeleton = {'kind': 'choices', 'choices': picked};
    background = ["Given the backend serves ${q('identity.default')}"];
  } else {
    final rows = hints!.rows;
    if (rows.length < 2)
      throw SynthError('${c.m.id}: an index needs two rows or more');
    for (final r in rows) {
      strings.add(
        str(
          c.key('Row${pascalCase(r.key)}'),
          'The ${r.label.toLowerCase()} row.',
          r.label,
          r.de,
        ),
      );
    }
    final tapped = rows[rng.nextInt(rows.length)];
    String phrase(String key) =>
        'the ${key.replaceAll('_', ' ')} page was opened';
    scenarios
      ..add({
        'id': 'MC-${c.module}-01',
        'title': 'The index shows its title and its rows',
        'tags': ['smoke'],
        'steps': [
          'When $openStep',
          'Then I see ${q(title.en)}',
          for (final r in rows) 'And I see ${q(r.label)}',
        ],
      })
      ..add({
        'id': 'MC-${c.module}-02',
        'title': 'A tap on a row asks the app to open it once',
        'steps': [
          'When $openStep',
          'And I tap ${q(tapped.label)}',
          'Then ${phrase(tapped.key)} {1} time',
          for (final r in rows)
            if (r != tapped) 'And ${phrase(r.key)} {0} time',
        ],
      })
      ..add({
        'id': 'MC-${c.module}-03',
        'title': 'In German the rows come from the German strings',
        'steps': [
          "Given the device locale is ${q('de')}",
          'When $openStep',
          'Then I see ${q(title.de)}',
          'And I see ${q(rows.first.de)}',
        ],
      });
    navigator = {
      'name': '${c.pascal}Navigator',
      'doc': 'What ${c.module} needs from outside.',
      'outbound': [for (final r in rows) 'open${pascalCase(r.key)}()'],
    };
    skeleton = {
      'kind': 'index',
      'rows': [
        for (final r in rows)
          {
            'key': camelCase(r.key),
            'calls': 'open${pascalCase(r.key)}',
            'phrase': phrase(r.key),
          },
      ],
    };
    background = const [];
  }

  final spec = {
    ...c.head(
      'settings',
      '${c.m.purpose} (synthesised from the catalogue, a $kind page).',
    ),
    'dev_deps': ['mc_mocked_backend'],
    'keep': <String>[],
    'navigator': navigator,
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
            kind == 'choices'
                ? '${c.m.purpose}. Each choice applies app-wide at once.'
                : '${c.m.purpose}. The index lists its rows; a tap on one hands over to the app.',
          ),
        ),
        if (background.isNotEmpty) 'background': background,
        'scenarios': scenarios,
      },
    ],
    'options': {
      'prefix': c.pascal,
      'body_key': '${kind!}BodyKey',
      'open_step': openStep,
      'pages': [
        {
          'screen': '${c.camel}Screen',
          'screen_name': c.module,
          'widget': pageWidget,
          'file': '${c.module}_page.dart',
        },
      ],
      'spacing': {
        'extension': '${c.pascal}Spacing',
        'gap': 'sectionGap',
        'word': 'section',
      },
      'skeleton': skeleton,
    },
  };
  return SynthResult(render(spec, c.header('the shape of zz_st_$kind')));
}
