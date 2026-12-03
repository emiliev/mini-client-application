// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:stories_details/src/domain/model/story.dart';
import 'package:stories_details/src/domain/repository/stories_details_repository.dart';
import 'package:stories_details/src/flow/stories_details_flow_state.dart';

part 'story_details_bloc.freezed.dart';
part 'story_details_event.dart';
part 'story_details_state.dart';

/// The details page's bloc: loads the story.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class StoryDetailsBloc
    extends McBloc<StoryDetailsEvent, StoryDetailsState> {
  StoryDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const StoryDetailsState.loading(), monitoring: monitoring) {
    on<StoryDetailsEvent>(_onEvent);
    add(const StoryDetailsEvent.load());
  }

  final StoriesDetailsRepository _repository;
  final FeatureFlowController<StoriesDetailsFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    StoryDetailsEvent event,
    Emitter<StoryDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const StoryDetailsState.loading());
          final result = await _repository.fetchStory(_flow.state.storyId);
          emit(
            result.fold(
              StoryDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const StoryDetailsState.notFound()
                  : StoryDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}
