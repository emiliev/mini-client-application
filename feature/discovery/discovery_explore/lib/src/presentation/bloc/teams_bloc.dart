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

part 'teams_bloc.freezed.dart';
part 'teams_event.dart';
part 'teams_state.dart';

/// The teams section: loads on its own, and hands a tapped team over.
@injectable
final class TeamsBloc
    extends DiscoveryExploreSectionBloc<TeamsEvent, TeamsState, List<Team>> {
  TeamsBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const TeamsState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: DiscoveryExploreSection.teams,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<TeamsEvent>(_onEvent);
  }

  final DiscoveryExploreRepository _repository;
  final DiscoveryExploreNavigator _navigator;

  Future<void> _onEvent(TeamsEvent event, Emitter<TeamsState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final team):
        // mcgen:keep teams.open
        if (startOpenGuard(team.id.value)) {
          tracker.itemTapped(
            section,
            DiscoveryExploreItemKind.team,
            '${team.id.value}',
          );
          _navigator.openTeam(team.id);
        }
      // mcgen:end teams.open
    }
  }

  @override
  Future<Result<List<Team>, ApiFailure>> fetch() => _repository.fetchTeams();

  @override
  bool isEmptyData(List<Team> data) => data.isEmpty;

  @override
  TeamsState loadingState() => const TeamsState.loading();

  @override
  TeamsState readyState(List<Team> data) => TeamsState.ready(data);

  @override
  TeamsState emptyState() => const TeamsState.empty();

  @override
  TeamsState failureState(ApiFailure error) => TeamsState.failure(error);
}
