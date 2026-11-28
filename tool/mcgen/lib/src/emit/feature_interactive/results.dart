// The results bloc: the round posted to the server, pinned to the session
// epoch (every await is a session boundary, F-0040 fact 21), sign-in for a
// signed-out player, Retry, play again, and one open per tap.

import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/emit/feature_interactive/model.dart';
import 'package:mcgen/src/emit/feature_interactive/text.dart';

void emitResults(Out ctx, IxModel m) {
  final base = 'lib/src/presentation/bloc/${m.prefixSnake}_results';
  ctx.file('${base}_bloc.dart', _bloc(m));
  ctx.file(
    '${base}_event.dart',
    "part of '${m.prefixSnake}_results_bloc.dart';\n\n${_event(m)}",
  );
  ctx.file(
    '${base}_state.dart',
    "part of '${m.prefixSnake}_results_bloc.dart';\n\n${_state(m)}",
  );
}

String _doc(IxModel m, String slot, String fallback, {String indent = ''}) =>
    docBlock(m.text(slot, fallback), indent: indent);

String _event(IxModel m) {
  final e = m.resultsEvent;
  final open = m.results['open']!;
  final openCase = '_${pascalCase(open)}';
  final id = m.openId;
  return '${_doc(m, 'results.event.doc', "What the results page asks for (Tide's sealed events).")}'
      'sealed class $e {\n'
      '  const $e();\n\n'
      '${_doc(m, 'results.event.start', 'The page is shown: signed in, the result is saved.', indent: '  ')}'
      '  const factory $e.start() = _Start;\n\n'
      '${_doc(m, 'results.event.save', 'Signed out, "Save your score" was tapped.', indent: '  ')}'
      '  const factory $e.save() = _Save;\n\n'
      '${_doc(m, 'results.event.retry', 'Retry after the result was not saved.', indent: '  ')}'
      '  const factory $e.retry() = _Retry;\n\n'
      '${_doc(m, 'results.event.play_again', 'A new round of the same setup.', indent: '  ')}'
      '  const factory $e.playAgain() = _PlayAgain;\n\n'
      '${_doc(m, 'results.event.open', 'An item of the round was tapped.', indent: '  ')}'
      '  const factory $e.$open($id id) = $openCase;\n'
      '}\n\n'
      'final class _Start extends $e {\n  const _Start();\n}\n\n'
      'final class _Save extends $e {\n  const _Save();\n}\n\n'
      'final class _Retry extends $e {\n  const _Retry();\n}\n\n'
      'final class _PlayAgain extends $e {\n  const _PlayAgain();\n}\n\n'
      'final class $openCase extends $e {\n  const $openCase(this.id);\n\n  final $id id;\n}\n';
}

String _state(IxModel m) {
  final s = m.resultsState;
  final server = m.results['server_type']!;
  return '${_doc(m, 'results.state.doc', "The results page's save state (Tide's shape, R16).")}'
      '@freezed\n'
      'sealed class $s with _\$$s {\n'
      '${_doc(m, 'results.state.saving', 'The result is on its way to the server.', indent: '  ')}'
      '  const factory $s.saving() = _Saving;\n\n'
      '${_doc(m, 'results.state.saved', "Saved: the server's score (authoritative).", indent: '  ')}'
      '  const factory $s.saved($server result) = _Saved;\n\n'
      '${_doc(m, 'results.state.not_saved', 'Not saved (a failed post, or the session changed meanwhile): the local\nscore with Retry. `McBloc` reports it.', indent: '  ')}'
      '  @Implements<McFailureState>()\n'
      '  const factory $s.notSaved(\n'
      '    ApiFailure error, {\n'
      '    StackTrace? stackTrace,\n'
      '  }) = _NotSaved;\n\n'
      '${_doc(m, 'results.state.signed_out', 'Nobody is signed in: the local score, and "Save your score".', indent: '  ')}'
      '  const factory $s.signedOut() = _SignedOut;\n\n'
      '${_doc(m, 'results.state.signing_in', 'The app is signing someone in for this save (`requestSignIn()`).', indent: '  ')}'
      '  const factory $s.signingIn() = _SigningIn;\n'
      '}\n';
}

String _bloc(IxModel m) {
  final open = m.results['open']!;
  final openCase = '_${pascalCase(open)}';
  final id = m.openId;
  final idFile = m.idOf(id)!.file;
  final p = m.prefixSnake;
  final uris = [
    'dart:async',
    'package:bloc/bloc.dart',
    'package:freezed_annotation/freezed_annotation.dart',
    'package:injectable/injectable.dart',
    'package:mc_api_errors/mc_api_errors.dart',
    'package:mc_bloc_kit/mc_bloc_kit.dart',
    'package:mc_monitoring/mc_monitoring.dart',
    'package:mc_session/mc_session.dart',
    m.uri('domain/model/$idFile'),
    m.uri(m.file('models')),
    m.uri(m.file('seeds')),
    m.uri('domain/repository/${m.module}_repository.dart'),
    m.uri('flow/${m.module}_flow_state.dart'),
    m.uri('navigator/${m.module}_navigator.dart'),
  ];
  final v = <String, String>{
    'Bloc': m.resultsBloc,
    'Event': m.resultsEvent,
    'State': m.resultsState,
    'Repository': m.repository,
    'FlowState': m.flowState,
    'Navigator': m.navigator,
    'Seeds': m.name('seeds'),
    'Finished': m.name('finished'),
    'Mismatch': '${m.prefix}ScoreMismatch',
    'Id': id,
    'openCase': openCase,
    'open': open,
    'guard': '${m.openGuardMs}',
    'submit': indent(m.results['submit']!, '      '),
    'playAgain': indent(m.results['play_again']!, '          '),
    'roundId': m.results['round_id']!,
    'd_guard': _doc(
      m,
      'results.guard',
      'How long after opening an item a second open of the same item is\nignored: the second tap of a double tap.',
    ),
    'd_mismatch': _doc(
      m,
      'results.mismatch',
      "The local and the server's score of a round differ: the server's is\nshown, and this is reported to monitoring once.",
    ),
    'd_class': _doc(
      m,
      'results.doc',
      'The results page: saves the round on the server, which scores it again\n(its score is authoritative).',
    ),
  };
  return tpl(
    '${imports(uris)}\n\n'
    "part '${p}_results_bloc.freezed.dart';\n"
    "part '${p}_results_event.dart';\n"
    "part '${p}_results_state.dart';\n\n"
    r'''
<<d_guard>>const Duration openGuard = Duration(milliseconds: <<guard>>);

<<d_mismatch>>final class <<Mismatch>> implements Exception {
  const <<Mismatch>>(
    this.roundId, {
    required this.local,
    required this.server,
  });

  final String roundId;
  final int local;
  final int server;

  @override
  String toString() =>
      '<<Mismatch>>($roundId: local $local, server $server)';
}

<<d_class>>@injectable
final class <<Bloc>>
    extends McBloc<<<Event>>, <<State>>> {
  <<Bloc>>(
    this._repository,
    this._flow,
    this._navigator,
    this._session,
    this._seeds,
    Monitoring monitoring,
  ) : _monitoring = monitoring,
      finished = _flow.state.result!,
      super(const <<State>>.saving(), monitoring: monitoring) {
    on<<<Event>>>(_onEvent);
  }

  final <<Repository>> _repository;
  final FeatureFlowController<<<FlowState>>> _flow;
  final <<Navigator>> _navigator;
  final SessionReader _session;
  final <<Seeds>> _seeds;
  final Monitoring _monitoring;

  /// The round this page shows, as the engine scored it.
  final <<Finished>> finished;

  bool _started = false;
  bool _mismatchReported = false;
  Timer? _openGuard;
  <<Id>>? _opened;

  Future<void> _onEvent(
    <<Event>> event,
    Emitter<<<State>>> emit,
  ) async {
    switch (event) {
      case _Start():
        if (_started) {
          return;
        }
        _started = true;
        if (_session.isSignedIn) {
          await _post(emit, _session.epoch);
        } else {
          emit(const <<State>>.signedOut());
        }
      case _Save():
        await _signInAndPost(emit);
      case _Retry():
        if (state is! _NotSaved) {
          return;
        }
        if (_session.isSignedIn) {
          await _post(emit, _session.epoch);
        } else {
          emit(const <<State>>.signedOut());
        }
      case _PlayAgain():
        if (_flow.state.result != null) {
<<playAgain>>
        }
      case <<openCase>>(:final id):
        if ((_openGuard?.isActive ?? false) && _opened == id) {
          return;
        }
        _openGuard?.cancel();
        _openGuard = Timer(openGuard, () {});
        _opened = id;
        // mcgen:keep results.open
        _navigator.<<open>>(id);
        // mcgen:end results.open
    }
  }

  Future<void> _signInAndPost(Emitter<<<State>>> emit) async {
    // One sign-in at a time: a second tap finds it signing in.
    if (state is! _SignedOut) {
      return;
    }
    emit(const <<State>>.signingIn());
    final signedIn = await _navigator.requestSignIn();
    if (isClosed) {
      return;
    }
    if (!signedIn || !_session.isSignedIn) {
      emit(const <<State>>.signedOut());
      return;
    }
    // The new user's session, read now: the post is for them only.
    await _post(emit, _session.epoch);
  }

  Future<void> _post(Emitter<<<State>>> emit, int epoch) async {
    emit(const <<State>>.saving());
    final result = await _repository.submit(
<<submit>>
      epoch: epoch,
    );
    if (isClosed) {
      return;
    }
    if (_session.epoch != epoch) {
      // The answer belongs to a session that is gone.
      emit(
        _session.isSignedIn
            ? const <<State>>.notSaved(
                ApiUnauthorized('The session changed'),
              )
            : const <<State>>.signedOut(),
      );
      return;
    }
    result.fold((server) {
      if (server.score != finished.score && !_mismatchReported) {
        _mismatchReported = true;
        unawaited(
          _monitoring.recordError(
            <<Mismatch>>(
              <<roundId>>,
              local: finished.score,
              server: server.score,
            ),
            StackTrace.current,
          ),
        );
      }
      emit(<<State>>.saved(server));
    }, (error) => emit(<<State>>.notSaved(error)));
  }

  @override
  Future<void> close() {
    _openGuard?.cancel();
    return super.close();
  }
}
''',
    v,
  );
}
