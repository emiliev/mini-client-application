import 'package:comics_variants/src/domain/model/issue_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'issue.freezed.dart';

/// A issue as this page shows it.
@freezed
abstract class Issue with _$Issue {
  const factory Issue({
    required IssueId id,
    required String title,
    required String format,
    required int pages,
    required int year,
    required int variantCovers,
  }) = _Issue;
}
