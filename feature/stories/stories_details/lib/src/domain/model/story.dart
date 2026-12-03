import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stories_details/src/domain/model/story_id.dart';

part 'story.freezed.dart';

/// A story as this page shows it.
@freezed
abstract class Story with _$Story {
  const factory Story({
    required StoryId id,
    required String title,
    required int parts,
    required int startIssue,
    required String tone,
  }) = _Story;
}
