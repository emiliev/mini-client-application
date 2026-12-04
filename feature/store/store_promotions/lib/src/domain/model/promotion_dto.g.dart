// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromotionDto _$PromotionDtoFromJson(Map<String, dynamic> json) =>
    _PromotionDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      banner: PromotionBannerDto.fromJson(
        json['banner'] as Map<String, dynamic>,
      ),
      discount: (json['discount'] as num).toInt(),
      endsInDays: (json['endsInDays'] as num).toInt(),
      membersOnly: json['membersOnly'] as bool,
    );

Map<String, dynamic> _$PromotionDtoToJson(_PromotionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'banner': instance.banner.toJson(),
      'discount': instance.discount,
      'endsInDays': instance.endsInDays,
      'membersOnly': instance.membersOnly,
    };

_PromotionBannerDto _$PromotionBannerDtoFromJson(Map<String, dynamic> json) =>
    _PromotionBannerDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$PromotionBannerDtoToJson(_PromotionBannerDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
