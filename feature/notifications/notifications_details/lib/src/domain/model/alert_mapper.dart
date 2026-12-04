import 'package:notifications_details/src/domain/model/alert.dart';
import 'package:notifications_details/src/domain/model/alert_dto.dart';
import 'package:notifications_details/src/domain/model/alert_id.dart';

extension AlertDtoMapper on AlertDto {
  Alert toDomain() => Alert(
    id: AlertId(id),
    headline: headline,
    topic: topic,
    ageHours: ageHours,
    read: read,
  );
}
