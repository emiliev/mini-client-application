// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_id.dart';

part 'profile_avatar_picker_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// avatar it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class ProfileAvatarPickerFlowState
    with _$ProfileAvatarPickerFlowState {
  const factory ProfileAvatarPickerFlowState({
    /// The avatar the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required AvatarId avatarId,
  }) = _ProfileAvatarPickerFlowState;
}
