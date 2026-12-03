import 'package:profile_avatar_picker/src/domain/model/avatar.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_dto.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_id.dart';

extension AvatarDtoMapper on AvatarDto {
  Avatar toDomain() => Avatar(id: AvatarId(id), name: name, animated: animated);
}
