import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_status/src/domain/model/service_id.dart';

part 'service.freezed.dart';

/// A service as this page shows it.
@freezed
abstract class Service with _$Service {
  const factory Service({
    required ServiceId id,
    required String name,
    required String state,
    required int uptime,
    required int latencyMs,
  }) = _Service;
}
