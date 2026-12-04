// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_event_bus/mc_event_bus.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_session/mc_session.dart';
import 'package:store_order_details/src/domain/model/purchase_id.dart';
import 'package:store_order_details/src/domain/repository/store_order_details_repository.dart';
import 'package:store_order_details/src/flow/store_order_details_flow_state.dart';
import 'package:store_order_details/src/navigator/store_order_details_navigator.dart';

part 'purchase_favourite_bloc.freezed.dart';
part 'purchase_favourite_event.dart';
part 'purchase_favourite_state.dart';

/// The `mc_event_bus` topic a favourite write announces (P1-18 AC6), so
/// whatever lists favourites refreshes.
const String favouritesTopic = 'favourites';

/// The favourite toggle's bloc.
///
/// - **Signed out:** a tap means "add it". It asks the app to sign in and
///   waits (`requestSignIn()`). On false nothing changes and no request is
///   made. On true it first reads the flag for the new session: if that user
///   already has the purchase, nothing is written; otherwise it is saved.
/// - **Signed in:** a tap flips the toggle at once (optimistic), then writes;
///   a failed write flips it back and shows an inline error.
/// - **One at a time:** a tap while a sign-in or a write is in flight is
///   ignored, so a double tap sends one request.
/// - **The session decides:** it follows `SessionReader.authState`. A
///   sign-in elsewhere reloads the flag for that user; a sign-out (a rejected
///   refresh included) shows "not a favourite". A change during a tap is
///   applied when the tap settles.
///
/// Every saved write publishes `DataChanged('favourites')` once, and a
/// `DataChanged('favourites')` from anyone else (another page of the same
/// purchase) reads the flag again.
@injectable
final class PurchaseFavouriteBloc
    extends McBloc<PurchaseFavouriteEvent, PurchaseFavouriteState> {
  PurchaseFavouriteBloc(
    this._repository,
    this._flow,
    this._navigator,
    this._session,
    this._bus,
    Monitoring monitoring,
  ) : super(const PurchaseFavouriteState.loading(), monitoring: monitoring) {
    on<PurchaseFavouriteEvent>(_onEvent);
    _sessionChanges = _session.authState.listen(
      (_) => add(const _SessionChanged()),
    );
    _favouriteChanges = _bus
        .onDataChanged(favouritesTopic)
        .listen((_) => add(const _FavouritesChanged()));
    add(const PurchaseFavouriteEvent.load());
  }

  final StoreOrderDetailsRepository _repository;
  final FeatureFlowController<StoreOrderDetailsFlowState> _flow;
  final StoreOrderDetailsNavigator _navigator;
  final SessionReader _session;
  final EventBus _bus;
  late final StreamSubscription<AuthStatus> _sessionChanges;
  late final StreamSubscription<DataChanged> _favouriteChanges;

  /// This bloc's own announcements still to arrive on the bus: each comes
  /// back to its publisher too, and is not a reason to read again.
  int _ownAnnouncements = 0;

  /// True from a tap until its sign-in and write settled.
  bool _busy = false;

  /// An announcement arrived while a tap was in flight: read the flag again
  /// once the tap settles (it was dropped for good before the review round).
  bool _stale = false;

  /// Numbers every read; only the newest one may write its answer, so reads
  /// that finish out of order cannot show an older value.
  int _loadSeq = 0;

  /// The session epoch the shown state belongs to; null before the first
  /// read. A session event for this same epoch changes nothing.
  int? _shownEpoch;

  PurchaseId get _purchaseId => _flow.state.purchaseId;

  Future<void> _onEvent(
    PurchaseFavouriteEvent event,
    Emitter<PurchaseFavouriteState> emit,
  ) async {
    switch (event) {
      case _Load():
        await _load(emit);
      case _FavouritesChanged():
        // Another page (or feature) wrote a favourite: read the flag again,
        // so two pages of the same purchase agree.
        if (_ownAnnouncements > 0) {
          _ownAnnouncements--;
        } else if (!_busy) {
          await _load(emit);
        } else {
          _stale = true;
        }
      case _SessionChanged():
        // During a tap the tap's own ending re-checks the session.
        if (!_busy && _session.epoch != _shownEpoch) {
          await _load(emit);
        }
      case _Toggle():
        if (_busy || state is _Loading) {
          return;
        }
        _busy = true;
        // A read still in flight predates this tap: it must not overwrite
        // what the tap shows or saves.
        _loadSeq++;
        try {
          await _toggle(emit);
        } finally {
          _busy = false;
        }
        if (_session.epoch != _shownEpoch || _stale) {
          await _load(emit);
        }
    }
  }

  /// Shows the flag for the current session: "not a favourite" signed out,
  /// the backend's answer signed in. Reads again if the session changed
  /// while it was reading.
  Future<void> _load(Emitter<PurchaseFavouriteState> emit) async {
    final epoch = _session.epoch;
    if (!_session.isSignedIn) {
      _shownEpoch = epoch;
      emit(const PurchaseFavouriteState.ready(favourite: false));
      return;
    }
    // A background refresh (same session, a value already shown) keeps that
    // value on screen: `loading` is for the first read and a new session.
    if (_shownEpoch != epoch || state is! _Ready) {
      emit(const PurchaseFavouriteState.loading());
    }
    final seq = ++_loadSeq;
    _stale = false;
    final result = await _repository.isFavourite(_purchaseId);
    if (seq != _loadSeq) {
      // A newer read started meanwhile and owns the answer.
      return;
    }
    if (_session.epoch != epoch) {
      return _load(emit);
    }
    _shownEpoch = epoch;
    emit(
      result.fold(
        (favourite) => PurchaseFavouriteState.ready(favourite: favourite),
        PurchaseFavouriteState.loadFailed,
      ),
    );
  }

  /// The app's sign-in for this tap. A navigator that fails (throws) is
  /// reported and counts as "not signed in", so the toggle never stays in
  /// `signingIn` (T-0087).
  Future<bool> _signIn() async {
    try {
      return await _navigator.requestSignIn();
    } on Object catch (error, stackTrace) {
      addError(error, stackTrace);
      return false;
    }
  }

  Future<void> _toggle(Emitter<PurchaseFavouriteState> emit) async {
    var current = switch (state) {
      _Ready(:final favourite) || _SaveFailed(:final favourite) => favourite,
      _LoadFailed() || _Loading() || _SigningIn() => false,
    };
    if (!_session.isSignedIn) {
      emit(const PurchaseFavouriteState.signingIn());
      if (!await _signIn() || !_session.isSignedIn) {
        _shownEpoch = _session.epoch;
        emit(const PurchaseFavouriteState.ready(favourite: false));
        return;
      }
      // A new session: its own flag decides, never the signed-out view.
      final epoch = _session.epoch;
      final fresh = await _repository.isFavourite(_purchaseId);
      if (_session.epoch != epoch) {
        // The session changed during the read (a sign-out, another user):
        // the answer belongs to a session that is gone, so nothing is
        // written. The tap's ending reloads for the current session.
        return;
      }
      _shownEpoch = epoch;
      final failure = fresh.fold<ApiFailure?>((_) => null, (error) => error);
      if (failure != null) {
        emit(PurchaseFavouriteState.loadFailed(failure));
        return;
      }
      if (fresh.getOrElse(() => false)) {
        // The tap meant "add", and this user already has it: no write.
        emit(const PurchaseFavouriteState.ready(favourite: true));
        return;
      }
      current = false;
    }
    // The toggle came from the state of `_shownEpoch`. If the session has
    // moved on and the bloc has not heard yet (its `_SessionChanged` is still
    // queued), the tap is dropped: it would write what another user never
    // saw. The tap's ending reloads for the current session.
    final epoch = _shownEpoch;
    if (epoch == null || epoch != _session.epoch) {
      return;
    }
    final wanted = !current;
    emit(PurchaseFavouriteState.ready(favourite: wanted, saving: true));
    final result = await _repository.setFavourite(
      _purchaseId,
      favourite: wanted,
      // The epoch checked just above: the request is not sent for any
      // other (T-0050), whatever happens before it leaves.
      epoch: epoch,
    );
    result.fold(
      (saved) {
        emit(PurchaseFavouriteState.ready(favourite: saved));
        _ownAnnouncements++;
        _bus.publish(const DataChanged(favouritesTopic));
      },
      (error) => emit(
        PurchaseFavouriteState.saveFailed(error, favourite: current),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _sessionChanges.cancel();
    await _favouriteChanges.cancel();
    return super.close();
  }
}
