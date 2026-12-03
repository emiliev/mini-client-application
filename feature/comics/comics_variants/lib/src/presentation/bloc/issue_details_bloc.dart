// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:comics_variants/src/domain/model/issue.dart';
import 'package:comics_variants/src/domain/repository/comics_variants_repository.dart';
import 'package:comics_variants/src/flow/comics_variants_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'issue_details_bloc.freezed.dart';
part 'issue_details_event.dart';
part 'issue_details_state.dart';

/// The details page's bloc: loads the issue.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class IssueDetailsBloc
    extends McBloc<IssueDetailsEvent, IssueDetailsState> {
  IssueDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const IssueDetailsState.loading(), monitoring: monitoring) {
    on<IssueDetailsEvent>(_onEvent);
    add(const IssueDetailsEvent.load());
  }

  final ComicsVariantsRepository _repository;
  final FeatureFlowController<ComicsVariantsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    IssueDetailsEvent event,
    Emitter<IssueDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const IssueDetailsState.loading());
          final result = await _repository.fetchIssue(_flow.state.issueId);
          emit(
            result.fold(
              IssueDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const IssueDetailsState.notFound()
                  : IssueDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}
