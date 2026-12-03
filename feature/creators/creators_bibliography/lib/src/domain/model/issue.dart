// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_bibliography/src/domain/model/issue_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'issue.freezed.dart';

@freezed
abstract class Issue with _$Issue {
  const factory Issue({
    required IssueId id,
    required String title,
    required ApiImage cover,
  }) = _Issue;
}
