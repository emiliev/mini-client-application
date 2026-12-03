import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_id.dart';

part 'avatar.freezed.dart';

/// A avatar as this page shows it.
@freezed
abstract class Avatar with _$Avatar {
  const factory Avatar({
    required AvatarId id,
    required String name,
    required bool animated,
  }) = _Avatar;
}
