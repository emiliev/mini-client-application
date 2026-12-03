// The interactive synthesiser (T-0087): a spec skeleton only. An IX module
// is its engine (ADR-0014): the rules, the scoring, the painters and the
// pages are hand-written, and the archetype renders the play and results
// blocs, the flow, the navigator and the strings around them (F-0078). The
// skeleton names every role the templates read after the module, in the
// untimed shape of tool/mcgen/test/fixtures/zz_ix_untimed, so the spec lints
// clean; the module builds only once a human has written what
// [SynthResult.handWork] lists.

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/spec_synth/archetypes/common.dart';
import 'package:mcgen/src/spec_synth/synth.dart';
import 'package:mcgen/src/spec_synth/yaml_out.dart';

SynthResult synthInteractive(SynthContext c) {
  final p = c.pascal;
  final domain = c.m.domain!;
  // What a finished round hands over: the domain's own item.
  final item = switch (domain) {
    'community' => 'poll',
    'timelines' => 'event',
    'trivia' => 'comic',
    _ => domain.endsWith('s') ? domain.substring(0, domain.length - 1) : domain,
  };
  final itemPascal = pascalCase(item);
  final id = '${itemPascal}Id';
  final title =
      c.m.synth?.title ?? Bilingual(_words(c.module), _words(c.module));
  final stem = c.module;
  final spec = {
    ...c.head(
      'interactive',
      '${c.m.purpose} (synthesised from the catalogue; the engine is hand-written).',
    ),
    'navigator': {
      'name': '${p}Navigator',
      'doc':
          "What ${c.module} needs from outside: intents in the feature's own language,\nnever routes (plan 01 section 4.1).",
      'outbound': ['open$itemPascal($id)', 'requestSignIn() -> Future<bool>'],
    },
    'l10n': {
      'locales': ['en', 'de', 'en_XA'],
      'strings': [
        str(
          c.key('SetupTitle'),
          "The setup page's app bar title.",
          title.en,
          title.de,
        ),
        str(c.key('Start'), 'Starts a round.', 'Start', 'Starten'),
      ],
    },
    'bdd': [
      {
        'feature': c.module,
        'title': title.en,
        'description': Block(
          wrap(
            '${c.m.purpose}. The engine (hand-written) decides what a move does; the flow, the blocs and the hand-over are the archetype\'s.',
          ),
        ),
        'scenarios': [
          {
            'id': 'MC-${c.module}-01',
            'title': 'A round starts from the setup page',
            'steps': [
              'When I open the ${title.en.toLowerCase()}',
              "And I tap ${q('Start')}",
              'Then the round has started',
            ],
          },
        ],
      },
    ],
    'options': {
      'prefix': p,
      'timed': false,
      'ids': [
        {
          'name': id,
          'type': 'int',
          'doc': "A $item's id in this feature's own vocabulary.",
        },
      ],
      'request': [
        {'name': 'mode', 'type': 'String'},
      ],
      'files': {
        'engine': 'domain/engine/${stem}_engine.dart',
        'models': 'domain/model/$stem.dart',
        'seeds': 'domain/model/round_seeds.dart',
        'analytics': 'domain/model/${stem}_analytics.dart',
      },
      'names': {
        'engine': '${p}Engine',
        'phase': '${p}Phase',
        'seeds': 'RoundSeeds',
        'request': 'RoundRequest',
        'finished': 'FinishedRound',
        'answered': 'AnsweredMove',
        'setup_page': '${p}SetupPage',
        'play_page': '${p}PlayPage',
        'results_page': '${p}ResultsPage',
        'setup_screen': '${c.camel}SetupScreen',
        'play_screen': '${c.camel}PlayScreen',
        'results_screen': '${c.camel}ResultsScreen',
      },
      'play': {
        'fetch': 'fetchRound',
        'fetch_args': Block(
          'mode: request.mode,\nseed: _seed ??= request.seed ?? _seeds.next(),',
        ),
        'answer': 'moveId',
        'finished': Block(
          'FinishedRound(\n  round: engine.round,\n  answers: engine.answers,\n  score: engine.score,\n  correct: engine.correct,\n)',
        ),
        'view_setup': 'final revealed = engine.revealed;',
      },
      'view': [
        {
          'name': 'number',
          'type': 'int',
          'from': 'engine.index + 1',
          'doc': 'From 1.',
        },
        {
          'name': 'answer',
          'type': 'AnsweredMove?',
          'from': 'revealed',
          'doc': 'The judged move, once revealed; null before.',
        },
        {'name': 'total', 'type': 'int', 'from': 'engine.total'},
        {'name': 'score', 'type': 'int', 'from': 'engine.score'},
        {
          'name': 'confirmingQuit',
          'type': 'bool',
          'from': '_confirmingQuit',
          'doc': 'The quit dialog should be open.',
        },
        {'name': 'isLast', 'type': 'bool', 'from': 'engine.isLast'},
      ],
      'results': {
        'submit': Block('finished.round.id,\nfinished.answers,'),
        'play_again': Block(
          'final round = finished.round;\n'
          '_flow.update(\n'
          '  (s) => s.copyWith(\n'
          '    result: null,\n'
          '    round: RoundRequest(mode: round.mode, seed: _seeds.next()),\n'
          '  ),\n'
          ');',
        ),
        'server_type': 'ServerResult',
        'open': 'open$itemPascal',
        'round_id': 'finished.round.id',
      },
    },
  };
  return SynthResult(
    render(
      spec,
      c.header(
        'a spec skeleton: the engine and its pages are hand work (F-0078)',
      ),
    ),
    handWork: [
      'the engine ${p}Engine (lib/src/domain/engine/${stem}_engine.dart, ADR-0014: pure Dart, integer arithmetic)',
      'the domain: models, DTOs, API and repository (fetchRound, submit), RoundSeeds, the analytics file',
      'the flow state, the setup bloc, the three pages, their widgets and painters',
      'the test env, the contract, flow-scope and architecture tests, and every BDD step (owned stubs)',
    ],
  );
}

String _words(String module) => capitalise(module.split('_').skip(1).join(' '));
