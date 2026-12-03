import 'package:creators_search/src/domain/model/creator_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'creator.freezed.dart';

/// A creator as this feature shows it. Domain model: no JSON, so a bare
/// `@freezed` (R30 is about models with JSON); the wire shape is `CreatorDto`.
@freezed
abstract class Creator with _$Creator {
  const factory Creator({
    required CreatorId id,
    required String name,
    required ApiImage portrait,
  }) = _Creator;
}
