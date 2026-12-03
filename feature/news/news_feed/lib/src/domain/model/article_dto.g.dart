// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleDto _$ArticleDtoFromJson(Map<String, dynamic> json) => _ArticleDto(
  id: (json['id'] as num).toInt(),
  headline: json['headline'] as String,
  picture: ArticlePictureDto.fromJson(json['picture'] as Map<String, dynamic>),
  section: json['section'] as String,
  minutes: (json['minutes'] as num).toInt(),
  featured: json['featured'] as bool,
);

Map<String, dynamic> _$ArticleDtoToJson(_ArticleDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'headline': instance.headline,
      'picture': instance.picture.toJson(),
      'section': instance.section,
      'minutes': instance.minutes,
      'featured': instance.featured,
    };

_ArticlePictureDto _$ArticlePictureDtoFromJson(Map<String, dynamic> json) =>
    _ArticlePictureDto(
      path: json['path'] as String,
      variant: json['variant'] as String,
    );

Map<String, dynamic> _$ArticlePictureDtoToJson(_ArticlePictureDto instance) =>
    <String, dynamic>{'path': instance.path, 'variant': instance.variant};
