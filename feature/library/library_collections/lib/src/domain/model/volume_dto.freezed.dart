// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'volume_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VolumeDto {

 int get id; String get title; VolumeCoverDto get cover; String get condition; bool get offline; int get valueCents;
/// Create a copy of VolumeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VolumeDtoCopyWith<VolumeDto> get copyWith => _$VolumeDtoCopyWithImpl<VolumeDto>(this as VolumeDto, _$identity);

  /// Serializes this VolumeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VolumeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VolumeDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.offline, _this.offline) || other.offline == _this.offline)&&(identical(other.valueCents, _this.valueCents) || other.valueCents == _this.valueCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VolumeDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.condition,_this.offline,_this.valueCents);
}

@override
String toString() {
  final _this = this as VolumeDto;
  return 'VolumeDto(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, condition: ${_this.condition}, offline: ${_this.offline}, valueCents: ${_this.valueCents})';
}


}

/// @nodoc
abstract mixin class $VolumeDtoCopyWith<$Res>  {
  factory $VolumeDtoCopyWith(VolumeDto value, $Res Function(VolumeDto) _then) = _$VolumeDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, VolumeCoverDto cover, String condition, bool offline, int valueCents
});


$VolumeCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$VolumeDtoCopyWithImpl<$Res>
    implements $VolumeDtoCopyWith<$Res> {
  _$VolumeDtoCopyWithImpl(this._self, this._then);

  final VolumeDto _self;
  final $Res Function(VolumeDto) _then;

/// Create a copy of VolumeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? condition = null,Object? offline = null,Object? valueCents = null,}) {
  return _then(VolumeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as VolumeCoverDto,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as bool,valueCents: null == valueCents ? _self.valueCents : valueCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of VolumeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeCoverDtoCopyWith<$Res> get cover {
  
  return $VolumeCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [VolumeDto].
extension VolumeDtoPatterns on VolumeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VolumeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VolumeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VolumeDto value)  $default,){
final _that = this;
switch (_that) {
case _VolumeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VolumeDto value)?  $default,){
final _that = this;
switch (_that) {
case _VolumeDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  VolumeCoverDto cover,  String condition,  bool offline,  int valueCents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VolumeDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.condition,_that.offline,_that.valueCents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  VolumeCoverDto cover,  String condition,  bool offline,  int valueCents)  $default,) {final _that = this;
switch (_that) {
case _VolumeDto():
return $default(_that.id,_that.title,_that.cover,_that.condition,_that.offline,_that.valueCents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  VolumeCoverDto cover,  String condition,  bool offline,  int valueCents)?  $default,) {final _that = this;
switch (_that) {
case _VolumeDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.condition,_that.offline,_that.valueCents);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _VolumeDto implements VolumeDto {
  const _VolumeDto({required this.id, required this.title, required this.cover, required this.condition, required this.offline, required this.valueCents});
  factory _VolumeDto.fromJson(Map<String, dynamic> json) => _$VolumeDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  VolumeCoverDto cover;
@override final  String condition;
@override final  bool offline;
@override final  int valueCents;

/// Create a copy of VolumeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VolumeDtoCopyWith<_VolumeDto> get copyWith => __$VolumeDtoCopyWithImpl<_VolumeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VolumeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VolumeDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.offline, offline) || other.offline == offline)&&(identical(other.valueCents, valueCents) || other.valueCents == valueCents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,condition,offline,valueCents);
}

@override
String toString() {
    return 'VolumeDto(id: $id, title: $title, cover: $cover, condition: $condition, offline: $offline, valueCents: $valueCents)';
}


}

/// @nodoc
abstract mixin class _$VolumeDtoCopyWith<$Res> implements $VolumeDtoCopyWith<$Res> {
  factory _$VolumeDtoCopyWith(_VolumeDto value, $Res Function(_VolumeDto) _then) = __$VolumeDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, VolumeCoverDto cover, String condition, bool offline, int valueCents
});


@override $VolumeCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$VolumeDtoCopyWithImpl<$Res>
    implements _$VolumeDtoCopyWith<$Res> {
  __$VolumeDtoCopyWithImpl(this._self, this._then);

  final _VolumeDto _self;
  final $Res Function(_VolumeDto) _then;

/// Create a copy of VolumeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? condition = null,Object? offline = null,Object? valueCents = null,}) {
  return _then(_VolumeDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as VolumeCoverDto,condition: null == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as bool,valueCents: null == valueCents ? _self.valueCents : valueCents // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of VolumeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeCoverDtoCopyWith<$Res> get cover {
  
  return $VolumeCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$VolumeCoverDto {

 String get path; String get variant;
/// Create a copy of VolumeCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VolumeCoverDtoCopyWith<VolumeCoverDto> get copyWith => _$VolumeCoverDtoCopyWithImpl<VolumeCoverDto>(this as VolumeCoverDto, _$identity);

  /// Serializes this VolumeCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VolumeCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VolumeCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VolumeCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as VolumeCoverDto;
  return 'VolumeCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $VolumeCoverDtoCopyWith<$Res>  {
  factory $VolumeCoverDtoCopyWith(VolumeCoverDto value, $Res Function(VolumeCoverDto) _then) = _$VolumeCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$VolumeCoverDtoCopyWithImpl<$Res>
    implements $VolumeCoverDtoCopyWith<$Res> {
  _$VolumeCoverDtoCopyWithImpl(this._self, this._then);

  final VolumeCoverDto _self;
  final $Res Function(VolumeCoverDto) _then;

/// Create a copy of VolumeCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(VolumeCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VolumeCoverDto].
extension VolumeCoverDtoPatterns on VolumeCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VolumeCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VolumeCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VolumeCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _VolumeCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VolumeCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _VolumeCoverDto() when $default != null:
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
case _VolumeCoverDto() when $default != null:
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
case _VolumeCoverDto():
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
case _VolumeCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VolumeCoverDto implements VolumeCoverDto {
  const _VolumeCoverDto({required this.path, required this.variant});
  factory _VolumeCoverDto.fromJson(Map<String, dynamic> json) => _$VolumeCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of VolumeCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VolumeCoverDtoCopyWith<_VolumeCoverDto> get copyWith => __$VolumeCoverDtoCopyWithImpl<_VolumeCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VolumeCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VolumeCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'VolumeCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$VolumeCoverDtoCopyWith<$Res> implements $VolumeCoverDtoCopyWith<$Res> {
  factory _$VolumeCoverDtoCopyWith(_VolumeCoverDto value, $Res Function(_VolumeCoverDto) _then) = __$VolumeCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$VolumeCoverDtoCopyWithImpl<$Res>
    implements _$VolumeCoverDtoCopyWith<$Res> {
  __$VolumeCoverDtoCopyWithImpl(this._self, this._then);

  final _VolumeCoverDto _self;
  final $Res Function(_VolumeCoverDto) _then;

/// Create a copy of VolumeCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_VolumeCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
