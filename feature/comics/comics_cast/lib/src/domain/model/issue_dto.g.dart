// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IssueDto _$IssueDtoFromJson(Map<String, dynamic> json) => _IssueDto(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  format: json['format'] as String,
  pages: (json['pages'] as num).toInt(),
  year: (json['year'] as num).toInt(),
  variantCovers: (json['variantCovers'] as num).toInt(),
);

Map<String, dynamic> _$IssueDtoToJson(_IssueDto instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'format': instance.format,
  'pages': instance.pages,
  'year': instance.year,
  'variantCovers': instance.variantCovers,
};

_FavouriteDto _$FavouriteDtoFromJson(Map<String, dynamic> json) =>
    _FavouriteDto(
      kind: json['kind'] as String,
      id: json['id'] as String,
      favourite: json['favourite'] as bool,
    );

Map<String, dynamic> _$FavouriteDtoToJson(_FavouriteDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'id': instance.id,
      'favourite': instance.favourite,
    };
