import 'package:system_status/src/domain/model/service.dart';
import 'package:system_status/src/domain/model/service_dto.dart';
import 'package:system_status/src/domain/model/service_id.dart';

extension ServiceDtoMapper on ServiceDto {
  Service toDomain() => Service(
    id: ServiceId(id),
    name: name,
    state: state,
    uptime: uptime,
    latencyMs: latencyMs,
  );
}
