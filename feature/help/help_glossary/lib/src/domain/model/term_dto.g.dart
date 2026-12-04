// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'term_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TermDto _$TermDtoFromJson(Map<String, dynamic> json) => _TermDto(
  id: (json['id'] as num).toInt(),
  term: json['term'] as String,
  picture: TermPictureDto.fromJson(json['picture'] as Map<String, dynamic>),
  since: (json['since'] as num).toInt(),
  related: (json['related'] as num).toInt(),
);

Map<String, dynamic> _$TermDtoToJson(_TermDto instance) => <String, dynamic>{
  'id': instance.id,
  'term': instance.term,
  'picture': instance.picture.toJson(),
  'since': instance.since,
  'related': instance.related,
};

_TermPictureDto _$TermPictureDtoFromJson(Map<String, dynamic> json) =>
    _TermPictureDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$TermPictureDtoToJson(_TermPictureDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
