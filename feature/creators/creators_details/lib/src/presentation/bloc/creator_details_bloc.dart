// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:creators_details/src/domain/model/creator.dart';
import 'package:creators_details/src/domain/repository/creators_details_repository.dart';
import 'package:creators_details/src/flow/creators_details_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'creator_details_bloc.freezed.dart';
part 'creator_details_event.dart';
part 'creator_details_state.dart';

/// The details page's bloc: loads the creator.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class CreatorDetailsBloc
    extends McBloc<CreatorDetailsEvent, CreatorDetailsState> {
  CreatorDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const CreatorDetailsState.loading(), monitoring: monitoring) {
    on<CreatorDetailsEvent>(_onEvent);
    add(const CreatorDetailsEvent.load());
  }

  final CreatorsDetailsRepository _repository;
  final FeatureFlowController<CreatorsDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    CreatorDetailsEvent event,
    Emitter<CreatorDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const CreatorDetailsState.loading());
          final result = await _repository.fetchCreator(_flow.state.creatorId);
          emit(
            result.fold(
              CreatorDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const CreatorDetailsState.notFound()
                  : CreatorDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}
