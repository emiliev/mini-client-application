// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/domain/model/request_dto.dart';
import 'package:developer_network_inspector/src/domain/model/request_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension RequestDtoMapper on RequestDto {
  Request toDomain() =>
      Request(id: RequestId(id), name: name, icon: icon.toDomain());
}

extension RequestIconDtoMapper on RequestIconDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension RequestPageMapper on ApiPage<RequestDto> {
  Page<Request> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
