// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiPage<T> _$ApiPageFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => ApiPage<T>(
  offset: (json['offset'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  count: (json['count'] as num).toInt(),
  results: (json['results'] as List<dynamic>).map(fromJsonT).toList(),
);

Map<String, dynamic> _$ApiPageToJson<T>(
  ApiPage<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'offset': instance.offset,
  'limit': instance.limit,
  'total': instance.total,
  'count': instance.count,
  'results': instance.results.map(toJsonT).toList(),
};
