// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:locations_list/src/domain/model/location.dart';
import 'package:locations_list/src/domain/model/location_dto.dart';
import 'package:locations_list/src/domain/model/location_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension LocationDtoMapper on LocationDto {
  Location toDomain() =>
      Location(id: LocationId(id), name: name, picture: picture.toDomain());
}

extension LocationPictureDtoMapper on LocationPictureDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension LocationPageMapper on ApiPage<LocationDto> {
  Page<Location> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
