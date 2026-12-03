// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:stories_list/src/domain/model/story_id.dart';

part 'story.freezed.dart';

@freezed
abstract class Story with _$Story {
  const factory Story({
    required StoryId id,
    required String title,
    required ApiImage cover,
  }) = _Story;
}
