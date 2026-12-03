// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoryDto {

 int get id; String get title; StoryCoverDto get cover; int get parts; int get startIssue; String get tone;
/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryDtoCopyWith<StoryDto> get copyWith => _$StoryDtoCopyWithImpl<StoryDto>(this as StoryDto, _$identity);

  /// Serializes this StoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.parts, _this.parts) || other.parts == _this.parts)&&(identical(other.startIssue, _this.startIssue) || other.startIssue == _this.startIssue)&&(identical(other.tone, _this.tone) || other.tone == _this.tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.parts,_this.startIssue,_this.tone);
}

@override
String toString() {
  final _this = this as StoryDto;
  return 'StoryDto(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, parts: ${_this.parts}, startIssue: ${_this.startIssue}, tone: ${_this.tone})';
}


}

/// @nodoc
abstract mixin class $StoryDtoCopyWith<$Res>  {
  factory $StoryDtoCopyWith(StoryDto value, $Res Function(StoryDto) _then) = _$StoryDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, StoryCoverDto cover, int parts, int startIssue, String tone
});


$StoryCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$StoryDtoCopyWithImpl<$Res>
    implements $StoryDtoCopyWith<$Res> {
  _$StoryDtoCopyWithImpl(this._self, this._then);

  final StoryDto _self;
  final $Res Function(StoryDto) _then;

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? parts = null,Object? startIssue = null,Object? tone = null,}) {
  return _then(StoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as StoryCoverDto,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as int,startIssue: null == startIssue ? _self.startIssue : startIssue // ignore: cast_nullable_to_non_nullable
as int,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryCoverDtoCopyWith<$Res> get cover {
  
  return $StoryCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoryDto].
extension StoryDtoPatterns on StoryDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryDto value)  $default,){
final _that = this;
switch (_that) {
case _StoryDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  StoryCoverDto cover,  int parts,  int startIssue,  String tone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.parts,_that.startIssue,_that.tone);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  StoryCoverDto cover,  int parts,  int startIssue,  String tone)  $default,) {final _that = this;
switch (_that) {
case _StoryDto():
return $default(_that.id,_that.title,_that.cover,_that.parts,_that.startIssue,_that.tone);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  StoryCoverDto cover,  int parts,  int startIssue,  String tone)?  $default,) {final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.parts,_that.startIssue,_that.tone);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _StoryDto implements StoryDto {
  const _StoryDto({required this.id, required this.title, required this.cover, required this.parts, required this.startIssue, required this.tone});
  factory _StoryDto.fromJson(Map<String, dynamic> json) => _$StoryDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  StoryCoverDto cover;
@override final  int parts;
@override final  int startIssue;
@override final  String tone;

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryDtoCopyWith<_StoryDto> get copyWith => __$StoryDtoCopyWithImpl<_StoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.parts, parts) || other.parts == parts)&&(identical(other.startIssue, startIssue) || other.startIssue == startIssue)&&(identical(other.tone, tone) || other.tone == tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,parts,startIssue,tone);
}

@override
String toString() {
    return 'StoryDto(id: $id, title: $title, cover: $cover, parts: $parts, startIssue: $startIssue, tone: $tone)';
}


}

/// @nodoc
abstract mixin class _$StoryDtoCopyWith<$Res> implements $StoryDtoCopyWith<$Res> {
  factory _$StoryDtoCopyWith(_StoryDto value, $Res Function(_StoryDto) _then) = __$StoryDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, StoryCoverDto cover, int parts, int startIssue, String tone
});


@override $StoryCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$StoryDtoCopyWithImpl<$Res>
    implements _$StoryDtoCopyWith<$Res> {
  __$StoryDtoCopyWithImpl(this._self, this._then);

  final _StoryDto _self;
  final $Res Function(_StoryDto) _then;

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? parts = null,Object? startIssue = null,Object? tone = null,}) {
  return _then(_StoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as StoryCoverDto,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as int,startIssue: null == startIssue ? _self.startIssue : startIssue // ignore: cast_nullable_to_non_nullable
as int,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StoryCoverDtoCopyWith<$Res> get cover {
  
  return $StoryCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$StoryCoverDto {

 String get path; String get variant;
/// Create a copy of StoryCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryCoverDtoCopyWith<StoryCoverDto> get copyWith => _$StoryCoverDtoCopyWithImpl<StoryCoverDto>(this as StoryCoverDto, _$identity);

  /// Serializes this StoryCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as StoryCoverDto;
  return 'StoryCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $StoryCoverDtoCopyWith<$Res>  {
  factory $StoryCoverDtoCopyWith(StoryCoverDto value, $Res Function(StoryCoverDto) _then) = _$StoryCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$StoryCoverDtoCopyWithImpl<$Res>
    implements $StoryCoverDtoCopyWith<$Res> {
  _$StoryCoverDtoCopyWithImpl(this._self, this._then);

  final StoryCoverDto _self;
  final $Res Function(StoryCoverDto) _then;

/// Create a copy of StoryCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(StoryCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryCoverDto].
extension StoryCoverDtoPatterns on StoryCoverDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryCoverDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _StoryCoverDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _StoryCoverDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String variant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String variant)  $default,) {final _that = this;
switch (_that) {
case _StoryCoverDto():
return $default(_that.path,_that.variant);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String variant)?  $default,) {final _that = this;
switch (_that) {
case _StoryCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryCoverDto implements StoryCoverDto {
  const _StoryCoverDto({required this.path, required this.variant});
  factory _StoryCoverDto.fromJson(Map<String, dynamic> json) => _$StoryCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of StoryCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryCoverDtoCopyWith<_StoryCoverDto> get copyWith => __$StoryCoverDtoCopyWithImpl<_StoryCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'StoryCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$StoryCoverDtoCopyWith<$Res> implements $StoryCoverDtoCopyWith<$Res> {
  factory _$StoryCoverDtoCopyWith(_StoryCoverDto value, $Res Function(_StoryCoverDto) _then) = __$StoryCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$StoryCoverDtoCopyWithImpl<$Res>
    implements _$StoryCoverDtoCopyWith<$Res> {
  __$StoryCoverDtoCopyWithImpl(this._self, this._then);

  final _StoryCoverDto _self;
  final $Res Function(_StoryCoverDto) _then;

/// Create a copy of StoryCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_StoryCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
