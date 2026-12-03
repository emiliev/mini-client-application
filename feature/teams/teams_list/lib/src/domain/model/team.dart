// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:teams_list/src/domain/model/team_id.dart';

part 'team.freezed.dart';

@freezed
abstract class Team with _$Team {
  const factory Team({
    required TeamId id,
    required String name,
    required ApiImage emblem,
  }) = _Team;
}
