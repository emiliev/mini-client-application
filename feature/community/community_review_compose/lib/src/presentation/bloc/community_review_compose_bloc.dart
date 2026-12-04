import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:community_review_compose/src/domain/model/review_id.dart';
import 'package:community_review_compose/src/domain/repository/community_review_compose_repository.dart';
import 'package:community_review_compose/src/flow/community_review_compose_flow_state.dart';
import 'package:community_review_compose/src/presentation/form/community_review_compose_form.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_forms/mc_forms.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:mc_session/mc_session.dart';

part 'community_review_compose_event.dart';
part 'community_review_compose_state.dart';

/// What a save returns when it stops before a write: the session it was
/// started for has ended (the bloc then shows the session-ended state,
/// whatever the save answered), or the form was closed.
const ApiFailure _stopped = ApiFailure.unauthorized(
  'The session changed or the form closed',
);

/// The form's bloc: one per flow (a lazy singleton of the flow's own
/// container), shared by the step pages, so the wizard's values outlive any
/// one page (going back keeps every step's values).
///
/// - **The wizard:** `mc_forms`' `WizardController`, one form over all
///   steps. Its step is mirrored in the flow state, so each step is a page
///   and a back gesture is a step back; a pop the flow reports is applied to
///   the wizard.
/// - **One save at a time:** the wizard runs one completion, so a double tap
///   on the last step's button sends one request.
/// - **The session decides:** the form belongs to the session it opened for.
///   After every await before a write the epoch is compared again (F-0040
///   fact 21), the write is pinned with `authPinned(epoch)`, and a result
///   that arrives for an ended session is not handed out: the form shows the
///   session-ended state and writes nothing more.
/// - **The result:** a saved item completes the flow with its id.
/// - **The backend's verdicts:** a `400` naming a field goes to that field's
///   step and shows the error under it (`WizardController.reject`).
/// - **Closed means stopped:** after every await it returns if the bloc was
///   closed (the user left while a save was in flight), so nothing is
///   emitted or written for a flow that is gone.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter.
@lazySingleton
final class CommunityReviewComposeBloc
    extends McBloc<CommunityReviewComposeEvent, CommunityReviewComposeState> {
  CommunityReviewComposeBloc(
    this._repository,
    this._flow,
    this._session,
    Monitoring monitoring,
  ) : super(const CommunityReviewComposeOpening(), monitoring: monitoring) {
    on<CommunityReviewComposeEvent>(_onEvent);
    _flowChanges = _flow.states.listen(_onFlowState);
    _sessionChanges = _session.authState.listen((_) {
      if (!isClosed) {
        add(const _SessionChanged());
      }
    });
    add(const _Start());
  }

  final CommunityReviewComposeRepository _repository;
  final FeatureFlowController<CommunityReviewComposeFlowState> _flow;
  final SessionReader _session;
  late final StreamSubscription<CommunityReviewComposeFlowState> _flowChanges;
  late final StreamSubscription<AuthStatus> _sessionChanges;

  /// Null until the form has a signed-in session, and again once that
  /// session ended.
  WizardController<ReviewId>? _wizard;

  /// The session epoch the form belongs to; null until it has one.
  int? _epoch;

  bool _ended = false;

  Future<void> _onEvent(
    CommunityReviewComposeEvent event,
    Emitter<CommunityReviewComposeState> emit,
  ) async {
    final wizard = _wizard;
    switch (event) {
      case _Start():
        _start();
      case _WizardChanged(:final wizard):
        if (_wizard != null) {
          emit(CommunityReviewComposeEditing(wizard));
        }
      case _FieldChanged(:final field, :final value):
        wizard?.setValue(field, value);
      case _Touched(:final field):
        wizard?.touch(field);
      case _Next():
        wizard?.next();
      case _BlockedNext():
        wizard?.touchCurrentStep();
      case _Back():
        wizard?.back();
      case _Submit():
        if (wizard != null) {
          await _submit(wizard, emit);
        }
      case _Close():
        _flow.complete();
      case _SessionChanged():
        _onSessionChanged(emit);
    }
  }

  /// The form needs a signed-in session: without one the flow ends with no
  /// result. The app signs the user in before it opens a flow that needs it.
  void _start() {
    if (!_session.isSignedIn) {
      _flow.complete();
      return;
    }
    _epoch = _session.epoch;
    final wizard = WizardController<ReviewId>(
      steps: communityReviewComposeSteps(),
      onState: _onWizardState,
      onComplete: _save,
    );
    _wizard = wizard;
    add(_WizardChanged(wizard.state));
  }

  /// The wizard's step is the flow's: a step change opens or closes step
  /// pages. Then the state comes back into the bloc as an event.
  void _onWizardState(WizardState<ReviewId> wizard) {
    if (_flow.state.step != wizard.stepIndex) {
      _flow.update((s) => s.copyWith(step: wizard.stepIndex));
    }
    if (!isClosed) {
      add(_WizardChanged(wizard));
    }
  }

  /// A step page was popped (a back gesture, the app bar's back): the
  /// wizard goes back with it, keeping every value. While a save runs the
  /// last page refuses the pop, so the two never disagree.
  void _onFlowState(CommunityReviewComposeFlowState flow) {
    final wizard = _wizard;
    if (wizard == null) {
      return;
    }
    while (flow.step < wizard.state.stepIndex && wizard.back()) {}
  }

  Future<void> _submit(
    WizardController<ReviewId> wizard,
    Emitter<CommunityReviewComposeState> emit,
  ) async {
    final outcome = await wizard.complete();
    if (outcome == null) {
      // Invalid (the wizard shows the first invalid step), or a save is
      // already running: a double tap sends one request.
      return;
    }
    if (isClosed) {
      return;
    }
    if (_session.epoch != _epoch) {
      // Whatever the save answered, it belongs to a session that is gone.
      _end(emit);
      return;
    }
    outcome.fold(_flow.complete, (error) {
      // A `400` naming a field the user can change: show it there.
      if (error case ApiClientError(
        status: 400,
        :final code,
        :final parameter,
      )) {
        final field = CommunityReviewComposeFields.ofParameter(parameter);
        if (field != null) {
          wizard.reject(field, serverError(code));
        }
      }
    });
  }

  /// The wizard's completion: one write, sent only while the form's session
  /// is current and the form is open (checked after the await in `_submit`
  /// too).
  Future<Result<ReviewId, ApiFailure>> _save(FormValues values) async {
    final epoch = _epoch;
    if (epoch == null || !_canWrite(epoch)) {
      return failure(_stopped);
    }
    return _repository.create(
      communityReviewComposeBodyOf(values),
      epoch: epoch,
    );
  }

  /// The form is open (`isClosed` turns true as soon as `close()` starts,
  /// which `close` below calls first) and still in its session.
  bool _canWrite(int epoch) => !isClosed && _session.epoch == epoch;

  void _onSessionChanged(Emitter<CommunityReviewComposeState> emit) {
    final epoch = _epoch;
    if (epoch == null || _ended || _session.epoch == epoch) {
      return;
    }
    if (_wizard?.state.isCompleting ?? false) {
      // A save is running: it re-checks the session once it settled.
      return;
    }
    _end(emit);
  }

  /// The session the form belongs to is gone: nothing more is written.
  void _end(Emitter<CommunityReviewComposeState> emit) {
    if (_ended || _flow.isCompleted) {
      return;
    }
    _ended = true;
    _wizard?.dispose();
    _wizard = null;
    _flow.update((s) => s.copyWith(step: 0));
    emit(const CommunityReviewComposeSessionEnded());
  }

  /// The flow's container disposes the bloc with the flow.
  @override
  @disposeMethod
  Future<void> close() async {
    // `super.close()` first: it closes the event stream at once, so
    // `isClosed` is true for every handler still awaiting something.
    final closed = super.close();
    _wizard?.dispose();
    await _flowChanges.cancel();
    await _sessionChanges.cancel();
    return closed;
  }
}
