import 'package:comics_variants/src/domain/model/issue.dart';
import 'package:comics_variants/src/domain/model/issue_dto.dart';
import 'package:comics_variants/src/domain/model/issue_id.dart';

extension IssueDtoMapper on IssueDto {
  Issue toDomain() => Issue(
    id: IssueId(id),
    title: title,
    format: format,
    pages: pages,
    year: year,
    variantCovers: variantCovers,
  );
}
