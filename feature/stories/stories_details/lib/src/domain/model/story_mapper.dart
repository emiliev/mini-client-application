import 'package:stories_details/src/domain/model/story.dart';
import 'package:stories_details/src/domain/model/story_dto.dart';
import 'package:stories_details/src/domain/model/story_id.dart';

extension StoryDtoMapper on StoryDto {
  Story toDomain() => Story(
    id: StoryId(id),
    title: title,
    parts: parts,
    startIssue: startIssue,
    tone: tone,
  );
}
