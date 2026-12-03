// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_bibliography/src/domain/model/issue.dart';
import 'package:creators_bibliography/src/domain/model/issue_dto.dart';
import 'package:creators_bibliography/src/domain/model/issue_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension IssueDtoMapper on IssueDto {
  Issue toDomain() =>
      Issue(id: IssueId(id), title: title, cover: cover.toDomain());
}

extension IssueCoverDtoMapper on IssueCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension IssuePageMapper on ApiPage<IssueDto> {
  Page<Issue> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
