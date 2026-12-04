// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:discovery_home/src/domain/model/discovery_home.dart';
import 'package:discovery_home/src/domain/model/discovery_home_analytics.dart';
import 'package:discovery_home/src/domain/repository/discovery_home_repository.dart';
import 'package:discovery_home/src/navigator/discovery_home_navigator.dart';
import 'package:discovery_home/src/presentation/bloc/discovery_home_section_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';

part 'events_bloc.freezed.dart';
part 'events_event.dart';
part 'events_state.dart';

/// The events section: loads on its own, and hands a tapped event over.
@injectable
final class EventsBloc
    extends DiscoveryHomeSectionBloc<EventsEvent, EventsState, List<Event>> {
  EventsBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const EventsState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: DiscoveryHomeSection.events,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<EventsEvent>(_onEvent);
  }

  final DiscoveryHomeRepository _repository;
  final DiscoveryHomeNavigator _navigator;

  Future<void> _onEvent(EventsEvent event, Emitter<EventsState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final event):
        // mcgen:keep events.open
        if (startOpenGuard(event.id.value)) {
          tracker.itemTapped(
            section,
            DiscoveryHomeItemKind.event,
            '${event.id.value}',
          );
          _navigator.openEvent(event.id);
        }
      // mcgen:end events.open
    }
  }

  @override
  Future<Result<List<Event>, ApiFailure>> fetch() => _repository.fetchEvents();

  @override
  bool isEmptyData(List<Event> data) => data.isEmpty;

  @override
  EventsState loadingState() => const EventsState.loading();

  @override
  EventsState readyState(List<Event> data) => EventsState.ready(data);

  @override
  EventsState emptyState() => const EventsState.empty();

  @override
  EventsState failureState(ApiFailure error) => EventsState.failure(error);
}
