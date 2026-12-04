// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leader_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaderDto _$LeaderDtoFromJson(Map<String, dynamic> json) => _LeaderDto(
  id: (json['id'] as num).toInt(),
  handle: json['handle'] as String,
  avatar: LeaderAvatarDto.fromJson(json['avatar'] as Map<String, dynamic>),
  points: (json['points'] as num).toInt(),
  streakDays: (json['streakDays'] as num).toInt(),
  moderator: json['moderator'] as bool,
);

Map<String, dynamic> _$LeaderDtoToJson(_LeaderDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'handle': instance.handle,
      'avatar': instance.avatar.toJson(),
      'points': instance.points,
      'streakDays': instance.streakDays,
      'moderator': instance.moderator,
    };

_LeaderAvatarDto _$LeaderAvatarDtoFromJson(Map<String, dynamic> json) =>
    _LeaderAvatarDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$LeaderAvatarDtoToJson(_LeaderAvatarDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
