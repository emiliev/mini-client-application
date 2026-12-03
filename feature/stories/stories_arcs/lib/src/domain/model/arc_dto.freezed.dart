// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arc_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArcDto {

 int get id; String get name; ArcBannerDto get banner; int get issueSpan; bool get crossover;
/// Create a copy of ArcDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArcDtoCopyWith<ArcDto> get copyWith => _$ArcDtoCopyWithImpl<ArcDto>(this as ArcDto, _$identity);

  /// Serializes this ArcDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArcDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArcDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.banner, _this.banner) || other.banner == _this.banner)&&(identical(other.issueSpan, _this.issueSpan) || other.issueSpan == _this.issueSpan)&&(identical(other.crossover, _this.crossover) || other.crossover == _this.crossover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArcDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.banner,_this.issueSpan,_this.crossover);
}

@override
String toString() {
  final _this = this as ArcDto;
  return 'ArcDto(id: ${_this.id}, name: ${_this.name}, banner: ${_this.banner}, issueSpan: ${_this.issueSpan}, crossover: ${_this.crossover})';
}


}

/// @nodoc
abstract mixin class $ArcDtoCopyWith<$Res>  {
  factory $ArcDtoCopyWith(ArcDto value, $Res Function(ArcDto) _then) = _$ArcDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, ArcBannerDto banner, int issueSpan, bool crossover
});


$ArcBannerDtoCopyWith<$Res> get banner;

}
/// @nodoc
class _$ArcDtoCopyWithImpl<$Res>
    implements $ArcDtoCopyWith<$Res> {
  _$ArcDtoCopyWithImpl(this._self, this._then);

  final ArcDto _self;
  final $Res Function(ArcDto) _then;

/// Create a copy of ArcDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? banner = null,Object? issueSpan = null,Object? crossover = null,}) {
  return _then(ArcDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as ArcBannerDto,issueSpan: null == issueSpan ? _self.issueSpan : issueSpan // ignore: cast_nullable_to_non_nullable
as int,crossover: null == crossover ? _self.crossover : crossover // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ArcDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArcBannerDtoCopyWith<$Res> get banner {
  
  return $ArcBannerDtoCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// Adds pattern-matching-related methods to [ArcDto].
extension ArcDtoPatterns on ArcDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArcDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArcDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArcDto value)  $default,){
final _that = this;
switch (_that) {
case _ArcDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArcDto value)?  $default,){
final _that = this;
switch (_that) {
case _ArcDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  ArcBannerDto banner,  int issueSpan,  bool crossover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArcDto() when $default != null:
return $default(_that.id,_that.name,_that.banner,_that.issueSpan,_that.crossover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  ArcBannerDto banner,  int issueSpan,  bool crossover)  $default,) {final _that = this;
switch (_that) {
case _ArcDto():
return $default(_that.id,_that.name,_that.banner,_that.issueSpan,_that.crossover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  ArcBannerDto banner,  int issueSpan,  bool crossover)?  $default,) {final _that = this;
switch (_that) {
case _ArcDto() when $default != null:
return $default(_that.id,_that.name,_that.banner,_that.issueSpan,_that.crossover);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ArcDto implements ArcDto {
  const _ArcDto({required this.id, required this.name, required this.banner, required this.issueSpan, required this.crossover});
  factory _ArcDto.fromJson(Map<String, dynamic> json) => _$ArcDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  ArcBannerDto banner;
@override final  int issueSpan;
@override final  bool crossover;

/// Create a copy of ArcDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArcDtoCopyWith<_ArcDto> get copyWith => __$ArcDtoCopyWithImpl<_ArcDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArcDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArcDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.banner, banner) || other.banner == banner)&&(identical(other.issueSpan, issueSpan) || other.issueSpan == issueSpan)&&(identical(other.crossover, crossover) || other.crossover == crossover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,banner,issueSpan,crossover);
}

@override
String toString() {
    return 'ArcDto(id: $id, name: $name, banner: $banner, issueSpan: $issueSpan, crossover: $crossover)';
}


}

/// @nodoc
abstract mixin class _$ArcDtoCopyWith<$Res> implements $ArcDtoCopyWith<$Res> {
  factory _$ArcDtoCopyWith(_ArcDto value, $Res Function(_ArcDto) _then) = __$ArcDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, ArcBannerDto banner, int issueSpan, bool crossover
});


@override $ArcBannerDtoCopyWith<$Res> get banner;

}
/// @nodoc
class __$ArcDtoCopyWithImpl<$Res>
    implements _$ArcDtoCopyWith<$Res> {
  __$ArcDtoCopyWithImpl(this._self, this._then);

  final _ArcDto _self;
  final $Res Function(_ArcDto) _then;

/// Create a copy of ArcDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? banner = null,Object? issueSpan = null,Object? crossover = null,}) {
  return _then(_ArcDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as ArcBannerDto,issueSpan: null == issueSpan ? _self.issueSpan : issueSpan // ignore: cast_nullable_to_non_nullable
as int,crossover: null == crossover ? _self.crossover : crossover // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ArcDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArcBannerDtoCopyWith<$Res> get banner {
  
  return $ArcBannerDtoCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// @nodoc
mixin _$ArcBannerDto {

 String get path; String get variant;
/// Create a copy of ArcBannerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArcBannerDtoCopyWith<ArcBannerDto> get copyWith => _$ArcBannerDtoCopyWithImpl<ArcBannerDto>(this as ArcBannerDto, _$identity);

  /// Serializes this ArcBannerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ArcBannerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArcBannerDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ArcBannerDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ArcBannerDto;
  return 'ArcBannerDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ArcBannerDtoCopyWith<$Res>  {
  factory $ArcBannerDtoCopyWith(ArcBannerDto value, $Res Function(ArcBannerDto) _then) = _$ArcBannerDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ArcBannerDtoCopyWithImpl<$Res>
    implements $ArcBannerDtoCopyWith<$Res> {
  _$ArcBannerDtoCopyWithImpl(this._self, this._then);

  final ArcBannerDto _self;
  final $Res Function(ArcBannerDto) _then;

/// Create a copy of ArcBannerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ArcBannerDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ArcBannerDto].
extension ArcBannerDtoPatterns on ArcBannerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArcBannerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArcBannerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArcBannerDto value)  $default,){
final _that = this;
switch (_that) {
case _ArcBannerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArcBannerDto value)?  $default,){
final _that = this;
switch (_that) {
case _ArcBannerDto() when $default != null:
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
case _ArcBannerDto() when $default != null:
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
case _ArcBannerDto():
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
case _ArcBannerDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArcBannerDto implements ArcBannerDto {
  const _ArcBannerDto({required this.path, required this.variant});
  factory _ArcBannerDto.fromJson(Map<String, dynamic> json) => _$ArcBannerDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ArcBannerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArcBannerDtoCopyWith<_ArcBannerDto> get copyWith => __$ArcBannerDtoCopyWithImpl<_ArcBannerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArcBannerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArcBannerDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ArcBannerDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ArcBannerDtoCopyWith<$Res> implements $ArcBannerDtoCopyWith<$Res> {
  factory _$ArcBannerDtoCopyWith(_ArcBannerDto value, $Res Function(_ArcBannerDto) _then) = __$ArcBannerDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ArcBannerDtoCopyWithImpl<$Res>
    implements _$ArcBannerDtoCopyWith<$Res> {
  __$ArcBannerDtoCopyWithImpl(this._self, this._then);

  final _ArcBannerDto _self;
  final $Res Function(_ArcBannerDto) _then;

/// Create a copy of ArcBannerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ArcBannerDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
