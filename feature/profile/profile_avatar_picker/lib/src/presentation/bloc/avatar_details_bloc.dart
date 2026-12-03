// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar.dart';
import 'package:profile_avatar_picker/src/domain/repository/profile_avatar_picker_repository.dart';
import 'package:profile_avatar_picker/src/flow/profile_avatar_picker_flow_state.dart';

part 'avatar_details_bloc.freezed.dart';
part 'avatar_details_event.dart';
part 'avatar_details_state.dart';

/// The details page's bloc: loads the avatar.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class AvatarDetailsBloc
    extends McBloc<AvatarDetailsEvent, AvatarDetailsState> {
  AvatarDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const AvatarDetailsState.loading(), monitoring: monitoring) {
    on<AvatarDetailsEvent>(_onEvent);
    add(const AvatarDetailsEvent.load());
  }

  final ProfileAvatarPickerRepository _repository;
  final FeatureFlowController<ProfileAvatarPickerFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    AvatarDetailsEvent event,
    Emitter<AvatarDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const AvatarDetailsState.loading());
          final result = await _repository.fetchAvatar(_flow.state.avatarId);
          emit(
            result.fold(
              AvatarDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const AvatarDetailsState.notFound()
                  : AvatarDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}
