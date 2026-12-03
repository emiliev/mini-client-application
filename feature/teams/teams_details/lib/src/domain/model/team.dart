import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:teams_details/src/domain/model/team_id.dart';

part 'team.freezed.dart';

/// A team as this page shows it.
@freezed
abstract class Team with _$Team {
  const factory Team({
    required TeamId id,
    required String name,
    required String base,
    required int founded,
    required int memberCount,
    required bool active,
  }) = _Team;
}
