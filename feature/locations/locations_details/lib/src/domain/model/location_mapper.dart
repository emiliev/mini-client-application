import 'package:locations_details/src/domain/model/location.dart';
import 'package:locations_details/src/domain/model/location_dto.dart';
import 'package:locations_details/src/domain/model/location_id.dart';

extension LocationDtoMapper on LocationDto {
  Location toDomain() => Location(
    id: LocationId(id),
    name: name,
    region: region,
    residents: residents,
    hidden: hidden,
  );
}
