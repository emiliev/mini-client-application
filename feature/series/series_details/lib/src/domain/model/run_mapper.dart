import 'package:series_details/src/domain/model/run.dart';
import 'package:series_details/src/domain/model/run_dto.dart';
import 'package:series_details/src/domain/model/run_id.dart';

extension RunDtoMapper on RunDto {
  Run toDomain() => Run(
    id: RunId(id),
    title: title,
    status: status,
    issueCount: issueCount,
    startYear: startYear,
  );
}
