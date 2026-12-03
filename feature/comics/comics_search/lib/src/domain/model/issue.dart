import 'package:comics_search/src/domain/model/issue_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'issue.freezed.dart';

/// A issue as this feature shows it. Domain model: no JSON, so a bare
/// `@freezed` (R30 is about models with JSON); the wire shape is `IssueDto`.
@freezed
abstract class Issue with _$Issue {
  const factory Issue({
    required IssueId id,
    required String title,
    required ApiImage cover,
  }) = _Issue;
}
