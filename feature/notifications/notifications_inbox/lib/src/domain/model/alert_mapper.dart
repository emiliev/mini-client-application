// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/domain/model/alert_dto.dart';
import 'package:notifications_inbox/src/domain/model/alert_id.dart';

/// Wire to domain.
extension AlertDtoMapper on AlertDto {
  Alert toDomain() =>
      Alert(id: AlertId(id), headline: headline, icon: icon.toDomain());
}

extension AlertIconDtoMapper on AlertIconDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension AlertPageMapper on ApiPage<AlertDto> {
  Page<Alert> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
