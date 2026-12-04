// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore_analytics.dart';
import 'package:discovery_explore/src/domain/repository/discovery_explore_repository.dart';
import 'package:discovery_explore/src/navigator/discovery_explore_navigator.dart';
import 'package:discovery_explore/src/presentation/bloc/discovery_explore_section_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';

part 'creators_bloc.freezed.dart';
part 'creators_event.dart';
part 'creators_state.dart';

/// The creators section: loads on its own, and hands a tapped creator over.
@injectable
final class CreatorsBloc
    extends
        DiscoveryExploreSectionBloc<
          CreatorsEvent,
          CreatorsState,
          List<Creator>
        > {
  CreatorsBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const CreatorsState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: DiscoveryExploreSection.creators,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<CreatorsEvent>(_onEvent);
  }

  final DiscoveryExploreRepository _repository;
  final DiscoveryExploreNavigator _navigator;

  Future<void> _onEvent(
    CreatorsEvent event,
    Emitter<CreatorsState> emit,
  ) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final creator):
        // mcgen:keep creators.open
        if (startOpenGuard(creator.id.value)) {
          tracker.itemTapped(
            section,
            DiscoveryExploreItemKind.creator,
            '${creator.id.value}',
          );
          _navigator.openCreator(creator.id);
        }
      // mcgen:end creators.open
    }
  }

  @override
  Future<Result<List<Creator>, ApiFailure>> fetch() =>
      _repository.fetchCreators();

  @override
  bool isEmptyData(List<Creator> data) => data.isEmpty;

  @override
  CreatorsState loadingState() => const CreatorsState.loading();

  @override
  CreatorsState readyState(List<Creator> data) => CreatorsState.ready(data);

  @override
  CreatorsState emptyState() => const CreatorsState.empty();

  @override
  CreatorsState failureState(ApiFailure error) => CreatorsState.failure(error);
}
