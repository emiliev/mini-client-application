import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:locations_details/src/domain/model/location_id.dart';

part 'location.freezed.dart';

/// A location as this page shows it.
@freezed
abstract class Location with _$Location {
  const factory Location({
    required LocationId id,
    required String name,
    required String region,
    required int residents,
    required bool hidden,
  }) = _Location;
}
