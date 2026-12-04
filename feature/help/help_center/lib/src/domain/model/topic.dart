import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:help_center/src/domain/model/topic_id.dart';
import 'package:mc_media/mc_media.dart';

part 'topic.freezed.dart';

/// A topic as this feature shows it. Domain model: no JSON, so a bare
/// `@freezed` (R30 is about models with JSON); the wire shape is `TopicDto`.
@freezed
abstract class Topic with _$Topic {
  const factory Topic({
    required TopicId id,
    required String title,
    required ApiImage picture,
  }) = _Topic;
}
