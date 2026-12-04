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

part 'issues_bloc.freezed.dart';
part 'issues_event.dart';
part 'issues_state.dart';

/// The issues section: loads on its own, and hands a tapped issue over.
@injectable
final class IssuesBloc
    extends DiscoveryHomeSectionBloc<IssuesEvent, IssuesState, List<Issue>> {
  IssuesBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const IssuesState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: DiscoveryHomeSection.issues,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<IssuesEvent>(_onEvent);
  }

  final DiscoveryHomeRepository _repository;
  final DiscoveryHomeNavigator _navigator;

  Future<void> _onEvent(IssuesEvent event, Emitter<IssuesState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final issue):
        // mcgen:keep issues.open
        if (startOpenGuard(issue.id.value)) {
          tracker.itemTapped(
            section,
            DiscoveryHomeItemKind.issue,
            '${issue.id.value}',
          );
          _navigator.openIssue(issue.id);
        }
      // mcgen:end issues.open
    }
  }

  @override
  Future<Result<List<Issue>, ApiFailure>> fetch() => _repository.fetchIssues();

  @override
  bool isEmptyData(List<Issue> data) => data.isEmpty;

  @override
  IssuesState loadingState() => const IssuesState.loading();

  @override
  IssuesState readyState(List<Issue> data) => IssuesState.ready(data);

  @override
  IssuesState emptyState() => const IssuesState.empty();

  @override
  IssuesState failureState(ApiFailure error) => IssuesState.failure(error);
}
