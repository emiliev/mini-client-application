// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommentDto _$CommentDtoFromJson(Map<String, dynamic> json) => _CommentDto(
  id: (json['id'] as num).toInt(),
  line: json['line'] as String,
  avatar: CommentAvatarDto.fromJson(json['avatar'] as Map<String, dynamic>),
  likes: (json['likes'] as num).toInt(),
  author: json['author'] as String,
  edited: json['edited'] as bool,
);

Map<String, dynamic> _$CommentDtoToJson(_CommentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'line': instance.line,
      'avatar': instance.avatar.toJson(),
      'likes': instance.likes,
      'author': instance.author,
      'edited': instance.edited,
    };

_CommentAvatarDto _$CommentAvatarDtoFromJson(Map<String, dynamic> json) =>
    _CommentAvatarDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$CommentAvatarDtoToJson(_CommentAvatarDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
