// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RequestDto _$RequestDtoFromJson(Map<String, dynamic> json) => _RequestDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  icon: RequestIconDto.fromJson(json['icon'] as Map<String, dynamic>),
  status: (json['status'] as num).toInt(),
  millis: (json['millis'] as num).toInt(),
);

Map<String, dynamic> _$RequestDtoToJson(_RequestDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon.toJson(),
      'status': instance.status,
      'millis': instance.millis,
    };

_RequestIconDto _$RequestIconDtoFromJson(Map<String, dynamic> json) =>
    _RequestIconDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$RequestIconDtoToJson(_RequestIconDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
