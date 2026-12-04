// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewDto _$ReviewDtoFromJson(Map<String, dynamic> json) => _ReviewDto(
  id: (json['id'] as num).toInt(),
  headline: json['headline'] as String,
  avatar: ReviewAvatarDto.fromJson(json['avatar'] as Map<String, dynamic>),
  rating: (json['rating'] as num).toInt(),
  helpful: (json['helpful'] as num).toInt(),
  spoiler: json['spoiler'] as bool,
  author: json['author'] as String,
);

Map<String, dynamic> _$ReviewDtoToJson(_ReviewDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'headline': instance.headline,
      'avatar': instance.avatar.toJson(),
      'rating': instance.rating,
      'helpful': instance.helpful,
      'spoiler': instance.spoiler,
      'author': instance.author,
    };

_ReviewAvatarDto _$ReviewAvatarDtoFromJson(Map<String, dynamic> json) =>
    _ReviewAvatarDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ReviewAvatarDtoToJson(_ReviewAvatarDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
