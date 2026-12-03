import 'package:teams_details/src/domain/model/team.dart';
import 'package:teams_details/src/domain/model/team_dto.dart';
import 'package:teams_details/src/domain/model/team_id.dart';

extension TeamDtoMapper on TeamDto {
  Team toDomain() => Team(
    id: TeamId(id),
    name: name,
    base: base,
    founded: founded,
    memberCount: memberCount,
    active: active,
  );
}
