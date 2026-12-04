// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'topic_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TopicDto _$TopicDtoFromJson(Map<String, dynamic> json) => _TopicDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  picture: TopicPictureDto.fromJson(json['picture'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TopicDtoToJson(_TopicDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'picture': instance.picture.toJson(),
};

_TopicPictureDto _$TopicPictureDtoFromJson(Map<String, dynamic> json) =>
    _TopicPictureDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$TopicPictureDtoToJson(_TopicPictureDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
