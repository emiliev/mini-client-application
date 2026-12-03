import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:stories_search/src/domain/model/story_id.dart';

part 'story.freezed.dart';

/// A story as this feature shows it. Domain model: no JSON, so a bare
/// `@freezed` (R30 is about models with JSON); the wire shape is `StoryDto`.
@freezed
abstract class Story with _$Story {
  const factory Story({
    required StoryId id,
    required String title,
    required ApiImage cover,
  }) = _Story;
}
