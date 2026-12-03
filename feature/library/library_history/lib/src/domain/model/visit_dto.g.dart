// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VisitDto _$VisitDtoFromJson(Map<String, dynamic> json) => _VisitDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  picture: VisitPictureDto.fromJson(json['picture'] as Map<String, dynamic>),
  minutesAgo: (json['minutesAgo'] as num).toInt(),
  finished: json['finished'] as bool,
);

Map<String, dynamic> _$VisitDtoToJson(_VisitDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'picture': instance.picture.toJson(),
  'minutesAgo': instance.minutesAgo,
  'finished': instance.finished,
};

_VisitPictureDto _$VisitPictureDtoFromJson(Map<String, dynamic> json) =>
    _VisitPictureDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$VisitPictureDtoToJson(_VisitPictureDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
