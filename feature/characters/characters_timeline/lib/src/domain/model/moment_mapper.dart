import 'package:characters_timeline/src/domain/model/moment.dart';
import 'package:characters_timeline/src/domain/model/moment_dto.dart';
import 'package:characters_timeline/src/domain/model/moment_id.dart';

extension MomentDtoMapper on MomentDto {
  Moment toDomain() =>
      Moment(id: MomentId(id), name: name, year: year, issue: issue, era: era);
}
