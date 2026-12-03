// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:events_participants/src/domain/model/event.dart';
import 'package:events_participants/src/domain/repository/events_participants_repository.dart';
import 'package:events_participants/src/flow/events_participants_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'event_details_bloc.freezed.dart';
part 'event_details_event.dart';
part 'event_details_state.dart';

/// The details page's bloc: loads the event.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class EventDetailsBloc
    extends McBloc<EventDetailsEvent, EventDetailsState> {
  EventDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const EventDetailsState.loading(), monitoring: monitoring) {
    on<EventDetailsEvent>(_onEvent);
    add(const EventDetailsEvent.load());
  }

  final EventsParticipantsRepository _repository;
  final FeatureFlowController<EventsParticipantsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    EventDetailsEvent event,
    Emitter<EventDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const EventDetailsState.loading());
          final result = await _repository.fetchEvent(_flow.state.eventId);
          emit(
            result.fold(
              EventDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const EventDetailsState.notFound()
                  : EventDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}
