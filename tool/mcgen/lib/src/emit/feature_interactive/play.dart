// The play bloc, its events and its states: the engine boundary of an
// interactive round (ADR-0014). The bloc keeps time (a timed round), the
// engine judges; pauses (background, covered, the quit dialog), the quit
// confirmation, an optional hint and the analytics hooks are the template.

import 'package:mcgen/src/emit/feature_interactive/model.dart';
import 'package:mcgen/src/emit/feature_interactive/text.dart';

void emitPlay(Out ctx, IxModel m) {
  final base = 'lib/src/presentation/bloc/${m.prefixSnake}_play';
  ctx.file('${base}_bloc.dart', _bloc(m));
  ctx.file(
    '${base}_event.dart',
    "part of '${m.prefixSnake}_play_bloc.dart';\n\n${_event(m)}",
  );
  ctx.file(
    '${base}_state.dart',
    "part of '${m.prefixSnake}_play_bloc.dart';\n\n${_state(m)}",
  );
}

String _join(List<String> blocks) => '${blocks.join('\n\n')}\n';

/// A doc comment slot at [indent], with a generic [fallback].
String _doc(IxModel m, String slot, String fallback, {String indent = ''}) =>
    docBlock(m.text(slot, fallback), indent: indent);

// --- events -------------------------------------------------------------------

String _event(IxModel m) {
  final e = m.playEvent;
  final timed = m.timed;
  // (slot, default doc, factory, case class, fields)
  final cases = <(String, String, String, String, List<(String, String)>)>[
    (
      'start',
      'The page is shown for the first time: the round loads and starts.',
      'start()',
      '_Start',
      [],
    ),
    (
      'retry',
      'Retry after the round failed to load.',
      'retry()',
      '_Retry',
      [],
    ),
    (
      'answer',
      'A choice was tapped.',
      'answer(String choiceId)',
      '_Answer',
      [
        ('String', 'choiceId'),
      ],
    ),
    (
      'next',
      'Next step (or the results, after the last).',
      'next()',
      '_Next',
      [],
    ),
    if (m.hasHint)
      ('use_hint', 'The hint was tapped.', 'useHint()', '_UseHint', []),
    if (timed) ...[
      (
        'foreground',
        'The app came to the foreground ([foreground] true) or left it.',
        'foreground({required bool foreground})',
        '_Foreground',
        [('bool', 'foreground')],
      ),
      (
        'shown',
        'The round is visible in the app ([shown] true) or covered.',
        'shown({required bool shown})',
        '_Shown',
        [('bool', 'shown')],
      ),
    ],
    (
      'quit_asked',
      'Quit (the close button, or a pop of the page) was asked for.',
      'quitAsked()',
      '_QuitAsked',
      [],
    ),
    (
      'quit_answered',
      "The quit dialog's answer: [confirmed] leaves, otherwise the round\nresumes.",
      'quitAnswered({required bool confirmed})',
      '_QuitAnswered',
      [('bool', 'confirmed')],
    ),
  ];
  String caseClass(
    String name,
    List<(String, String)> fields, {
    bool named = false,
    String? doc,
  }) {
    final ctor = fields.isEmpty
        ? 'const $name();'
        : named
        ? 'const $name({${fields.map((f) => 'required this.${f.$2}').join(', ')}});'
        : 'const $name(${fields.map((f) => 'this.${f.$2}').join(', ')});';
    return '${docBlock(doc)}final class $name extends $e {\n  $ctor\n'
        '${fields.isEmpty ? '' : '\n${[for (final f in fields) '  final ${f.$1} ${f.$2};'].join('\n')}\n'}}';
  }

  return _join([
    '${_doc(m, 'play.event.doc', "What the play page asks for (Tide's sealed events).")}'
        'sealed class $e {\n'
        '  const $e();\n\n'
        '${[
          for (final (slot, doc, factory, cls, _) in cases) '${_doc(m, 'play.event.$slot', doc, indent: '  ')}  const factory $e.$factory = $cls;',
        ].join('\n\n')}\n}',
    for (final (_, _, factory, cls, fields) in cases)
      caseClass(cls, fields, named: factory.contains('{required')),
    if (timed) ...[
      caseClass('_Tick', [], doc: "Internal: the countdown's frame timer."),
      caseClass(
        '_TimeUp',
        [],
        doc: "Internal: the question's limit was reached.",
      ),
    ],
  ]);
}

// --- state --------------------------------------------------------------------

String _state(IxModel m) {
  final s = m.playState;
  final b = StringBuffer();
  final fields = [
    for (final (i, f) in m.view.indexed)
      '${f.doc == null ? '' : '${i > 0 ? '\n' : ''}${docBlock(f.doc, indent: '    ')}'}'
          '    required ${f.type} ${f.name},',
  ].join('\n');
  b.write(
    _join([
      "${_doc(m, 'play.state.doc', "The play page's state (Tide's shape, R16).")}"
          '@freezed\n'
          'sealed class $s with _\$$s {\n'
          '${_doc(m, 'play.state.loading', 'The round is loading.', indent: '  ')}'
          '  const factory $s.loading() = _Loading;\n\n'
          '${_doc(m, 'play.state.failure', 'The round could not be loaded (`McBloc` reports it).', indent: '  ')}'
          '  @Implements<McFailureState>()\n'
          '  const factory $s.failure(\n'
          '    ApiFailure error, {\n'
          '    StackTrace? stackTrace,\n'
          '  }) = _Failure;\n\n'
          '${_doc(m, 'play.state.playing', 'A step is asked or revealed.', indent: '  ')}'
          '  const factory $s.playing(PlayView view) = _Playing;\n'
          '}',
      '${_doc(m, 'play.view.doc', 'What the play page shows of the current step.')}'
          '@freezed\n'
          'abstract class PlayView with _\$PlayView {\n'
          '  const factory PlayView({\n$fields\n  }) = _PlayView;\n'
          '}',
    ]),
  );
  return b.toString();
}

// --- the bloc -----------------------------------------------------------------

String _bloc(IxModel m) {
  final timed = m.timed;
  final hint = m.hasHint;
  final tracker = m.hasTracker;
  final uris = [
    'dart:async',
    'package:bloc/bloc.dart',
    'package:freezed_annotation/freezed_annotation.dart',
    'package:injectable/injectable.dart',
    'package:mc_api_errors/mc_api_errors.dart',
    'package:mc_bloc_kit/mc_bloc_kit.dart',
    if (hint) 'package:mc_feature_flags/mc_feature_flags.dart',
    'package:mc_monitoring/mc_monitoring.dart',
    m.uri(m.file('engine')),
    m.uri(m.file('models')),
    m.uri(m.file('seeds')),
    if (tracker) m.uri(m.file('analytics')),
    m.uri('domain/repository/${m.module}_repository.dart'),
    if (timed) m.uri(m.file('ticker')),
    if (hint) m.uri(m.file('flags')),
    m.uri('flow/${m.module}_flow_state.dart'),
  ];
  final p = m.prefixSnake;
  final bloc = m.playBloc;
  final event = m.playEvent;
  final state = m.playState;
  final engine = m.name('engine');
  final phase = m.name('phase');
  final seeds = m.name('seeds');
  final v = <String, String>{
    'Bloc': bloc,
    'Event': event,
    'State': state,
    'FlowState': m.flowState,
    'Repository': m.repository,
    'Engine': engine,
    'Phase': phase,
    'Seeds': seeds,
    'fetch': m.play['fetch']!,
    'fetchArgs': m.play['fetch_args']!,
  };
  String t(String raw) => tpl(raw, v);

  final head =
      '${imports(uris)}\n\n'
      "part '${p}_play_bloc.freezed.dart';\n"
      "part '${p}_play_event.dart';\n"
      "part '${p}_play_state.dart';\n\n";
  final pauseEnum = timed
      ? '${_doc(m, 'play.pause.doc', 'Why the countdown is not running.')}'
            'enum _Pause {\n'
            '${_doc(m, 'play.pause.background', 'The app is not in the foreground (`AppLifecycleState` other than\n`resumed`).', indent: '  ')}'
            '  background,\n\n'
            '${_doc(m, 'play.pause.covered', 'Another screen or a popup covers the round.', indent: '  ')}'
            '  covered,\n\n'
            '${_doc(m, 'play.pause.quit', 'The quit dialog is open.', indent: '  ')}'
            '  quitDialog,\n'
            '}\n\n'
      : '';
  final params = [
    'this._repository',
    'this._flow',
    if (hint) 'this._flags',
    if (tracker) 'this._tracker',
    'this._seeds',
    if (timed) '${m.name('ticker')} ticker',
    'Monitoring monitoring',
  ];
  final init = timed
      ? ') : _ticker = ticker,\n'
            '      _clock = ${m.name('clock')}(ticker.now),\n'
            '      super(const $state.loading(), monitoring: monitoring) {'
      : ') : super(const $state.loading(), monitoring: monitoring) {';
  final fields = [
    'final ${m.repository} _repository;',
    'final FeatureFlowController<${m.flowState}> _flow;',
    if (hint) 'final ${m.play['hint_flags_type']} _flags;',
    if (tracker) 'final AnalyticsTracker _tracker;',
    'final $seeds _seeds;',
    if (timed) 'final ${m.name('ticker')} _ticker;',
    if (timed) 'final ${m.name('clock')} _clock;',
  ];
  final state0 = StringBuffer()
    ..writeln('  $engine? _engine;\n')
    ..write(
      _doc(
        m,
        'play.seed',
        "The round's seed: the request's, or one drawn once (a Retry plays the\nsame round).",
        indent: '  ',
      ),
    )
    ..writeln('  int? _seed;')
    ..writeln('  bool _started = false;\n')
    ..write(
      _doc(
        m,
        'play.left',
        'The round was left (quit). A round that loads after that is dropped:\nno engine, no start event, no timers.',
        indent: '  ',
      ),
    )
    ..writeln('  bool _left = false;')
    ..writeln(hint ? '  bool _hintOffered = false;' : '')
    ..writeln('  bool _confirmingQuit = false;');
  if (timed) {
    state0
      ..writeln('  final Set<_Pause> _pauses = {};')
      ..writeln('  Timer? _frame;')
      ..writeln('  Timer? _due;');
  }
  final cases = [
    '      case _Start():\n        await _start(emit);',
    '      case _Retry():\n        if (state is _Failure) {\n          await _load(emit);\n        }',
    '      case _Answer(:final choiceId):\n        _answer(emit, choiceId);',
    if (timed) '      case _Tick():\n        _tick(emit);',
    if (timed) '      case _TimeUp():\n        _timeUp(emit);',
    '      case _Next():\n        _next(emit);',
    if (hint) '      case _UseHint():\n        _useHint(emit);',
    if (timed) '      case _Foreground(:final foreground):\n        _setPause(emit, _Pause.background, paused: !foreground);',
    if (timed) '      case _Shown(:final shown):\n        _setPause(emit, _Pause.covered, paused: !shown);',
    '      case _QuitAsked():\n        _quitAsked(emit);',
    '      case _QuitAnswered(:final confirmed):\n        _quitAnswered(emit, confirmed);',
  ];
  final pausedGuard = timed ? ' ||\n        _pauses.isNotEmpty' : '';
  final answerGuard = [
    'engine == null',
    'engine.phase != $phase.asking',
    if (timed) '_pauses.isNotEmpty',
    if (hint) 'engine.hiddenChoices.contains(choiceId)',
  ].join(' ||\n        ');
  final onStarted = tracker
      ? '${indent(m.play['on_started']!, '      ')}\n'
      : '';
  final body = StringBuffer()
    ..write('''
  Future<void> _onEvent(
    $event event,
    Emitter<$state> emit,
  ) async {
    switch (event) {
${cases.join('\n')}
    }
  }

  Future<void> _start(Emitter<$state> emit) async {
    if (_started) {
      return;
    }
    _started = true;
    await _load(emit);
  }

  Future<void> _load(Emitter<$state> emit) async {
    final request = _flow.state.round;
    if (request == null) {
      return;
    }
    emit(const $state.loading());
    final result = await _repository.${v['fetch']}(
${indent(v['fetchArgs']!, '      ')}
    );
${_doc(m, 'play.load_left', 'The player may have left while it loaded (the page is still on its\nway out, so the bloc is not closed yet).', indent: '    ').replaceAll('///', '//')}    if (isClosed || _left) {
      return;
    }
    result.fold((round) {
      _engine = $engine(round);
${hint ? '      _hintOffered = ${m.play['hint_offered']};\n' : ''}$onStarted      _ask(emit);
    }, (error) => emit($state.failure(error)));
  }

''');
  if (timed) {
    body.write('''
  /// The current question starts: its clock from 0, its timers.
  void _ask(Emitter<$state> emit) {
    _clock.restart();
    if (_pauses.isNotEmpty) {
      _clock.pause();
    }
    _schedule();
    emit($state.playing(_view()));
  }

  /// The timers for the question being asked, when nothing pauses it.
  void _schedule() {
    _frame?.cancel();
    _due?.cancel();
    final engine = _engine;
    if (engine == null ||
        engine.phase != $phase.asking ||
        _pauses.isNotEmpty) {
      return;
    }
    _frame = _ticker.every(${m.name('ticker')}.frame, () => _send(const _Tick()));
    _due = _ticker.after(
      Duration(milliseconds: engine.remainingMs(_clock.elapsedMs)),
      () => _send(const _TimeUp()),
    );
  }

  void _send($event event) {
    if (!isClosed) {
      add(event);
    }
  }

  void _tick(Emitter<$state> emit) {
    if (_engine?.phase == $phase.asking) {
      emit($state.playing(_view()));
    }
  }

  void _timeUp(Emitter<$state> emit) {
    final engine = _engine;
    if (engine == null ||
        engine.phase != $phase.asking$pausedGuard) {
      return;
    }
    _reveal(emit, engine.timeOut());
  }

''');
  } else {
    body.write('''
  /// The next step starts.
  void _ask(Emitter<$state> emit) {
    emit($state.playing(_view()));
  }

''');
  }
  body.write('''
  void _answer(Emitter<$state> emit, String choiceId) {
    final engine = _engine;
    if ($answerGuard) {
      return;
    }
    _reveal(emit, engine.answer(${m.play['answer']}));
  }

  void _reveal(Emitter<$state> emit, ${m.name('answered')} answered) {
${timed ? '    _clock.pause();\n    _schedule();\n' : ''}${tracker ? '${indent(m.play['on_answered']!, '    ')}\n' : ''}    emit($state.playing(_view()));
  }

  void _next(Emitter<$state> emit) {
    final engine = _engine;
    if (engine == null || engine.phase != $phase.revealed) {
      return;
    }
    engine.next();
    if (engine.phase == $phase.finished) {
${tracker ? '${indent(m.play['on_finished']!, '      ')}\n' : ''}      _flow.update(
        (s) => s.copyWith(
          round: null,
          result: ${m.play['finished']},
        ),
      );
      return;
    }
    _ask(emit);
  }

''');
  if (hint) {
    body.write('''
  void _useHint(Emitter<$state> emit) {
    final engine = _engine;
${_doc(m, 'play.hint_wait', 'Paused (background, covered, the quit dialog), nobody can see the\nquestion: the hint waits, and stays available.', indent: '    ').replaceAll('///', '//')}    if (engine == null ||
        !_hintOffered ||
        !engine.canUseHint${timed ? ' ||\n        _pauses.isNotEmpty' : ''}) {
      return;
    }
    engine.useHint();
    emit($state.playing(_view()));
  }

''');
  }
  if (timed) {
    body.write('''
  void _setPause(
    Emitter<$state> emit,
    _Pause reason, {
    required bool paused,
  }) {
    final changed = paused ? _pauses.add(reason) : _pauses.remove(reason);
    final engine = _engine;
    if (!changed || engine == null) {
      return;
    }
    if (engine.phase == $phase.asking) {
      if (_pauses.isEmpty) {
        _clock.resume();
      } else {
        _clock.pause();
      }
    }
    _schedule();
    if (engine.phase != $phase.finished) {
      emit($state.playing(_view()));
    }
  }

''');
  }
  body.write('''
  void _quitAsked(Emitter<$state> emit) {
    final engine = _engine;
    if (engine == null) {
      // Nothing played yet (loading, or the round failed): leave at once.
      _leave();
      return;
    }
    if (_confirmingQuit) {
      return;
    }
    _confirmingQuit = true;
${timed ? '    _setPause(emit, _Pause.quitDialog, paused: true);' : '    emit($state.playing(_view()));'}
  }

  void _quitAnswered(Emitter<$state> emit, bool confirmed) {
    if (!_confirmingQuit) {
      return;
    }
    _confirmingQuit = false;
    if (confirmed) {
      _leave();
      return;
    }
${timed ? '    _setPause(emit, _Pause.quitDialog, paused: false);' : '    emit($state.playing(_view()));'}
  }

  /// Leaves the round: back to the setup page, or out of the flow when it
  /// was opened at the round.
  void _leave() {
    _left = true;
${timed ? '    _frame?.cancel();\n    _due?.cancel();\n' : ''}    if (_flow.state.linked) {
      _flow.complete();
    } else {
      _flow.update((s) => s.copyWith(round: null));
    }
  }

  PlayView _view() {
    final engine = _engine!;
${indent(m.play['view_setup']!, '    ')}
    return PlayView(
${[for (final f in m.view) '      ${f.name}: ${f.from},'].join('\n')}
    );
  }

${timed ? '''
  @override
  Future<void> close() {
    _frame?.cancel();
    _due?.cancel();
    return super.close();
  }
''' : ''}}
''');
  return t(
    '$head$pauseEnum${_doc(m, 'play.doc', 'The play page: loads the round, wraps the engine and keeps its time.')}'
    '@injectable\n'
    'final class <<Bloc>> extends McBloc<<<Event>>, <<State>>> {\n'
    '  <<Bloc>>(\n'
    '    ${params.join(',\n    ')},\n'
    '  $init\n'
    '    on<<<Event>>>(_onEvent);\n'
    '  }\n\n'
    '  ${fields.join('\n  ')}\n\n'
    '$state0'
    '\n$body',
  );
}
