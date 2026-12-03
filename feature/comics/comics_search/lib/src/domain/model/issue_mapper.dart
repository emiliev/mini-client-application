import 'package:comics_search/src/domain/model/issue.dart';
import 'package:comics_search/src/domain/model/issue_dto.dart';
import 'package:comics_search/src/domain/model/issue_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain. An unknown variant name throws a `FormatException`, which
/// the repository's `apiCall` turns into `ApiMalformed`.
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
