// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/model/leader_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'leader.freezed.dart';

@freezed
abstract class Leader with _$Leader {
  const factory Leader({
    required LeaderId id,
    required String handle,
    required ApiImage avatar,
  }) = _Leader;
}
