// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AchievementDto _$AchievementDtoFromJson(Map<String, dynamic> json) =>
    _AchievementDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      badge: AchievementBadgeDto.fromJson(
        json['badge'] as Map<String, dynamic>,
      ),
      earnedBy: (json['earnedBy'] as num).toInt(),
      secret: json['secret'] as bool,
    );

Map<String, dynamic> _$AchievementDtoToJson(_AchievementDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'badge': instance.badge.toJson(),
      'earnedBy': instance.earnedBy,
      'secret': instance.secret,
    };

_AchievementBadgeDto _$AchievementBadgeDtoFromJson(Map<String, dynamic> json) =>
    _AchievementBadgeDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$AchievementBadgeDtoToJson(
  _AchievementBadgeDto instance,
) => <String, dynamic>{'path': instance.path, 'variant': instance.variant};
