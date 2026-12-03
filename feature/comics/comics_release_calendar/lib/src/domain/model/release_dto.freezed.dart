// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'release_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReleaseDto {

 int get id; String get title; ReleaseBannerDto get banner; int get issues; int get year; bool get highlighted;
/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReleaseDtoCopyWith<ReleaseDto> get copyWith => _$ReleaseDtoCopyWithImpl<ReleaseDto>(this as ReleaseDto, _$identity);

  /// Serializes this ReleaseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReleaseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReleaseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.banner, _this.banner) || other.banner == _this.banner)&&(identical(other.issues, _this.issues) || other.issues == _this.issues)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.highlighted, _this.highlighted) || other.highlighted == _this.highlighted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReleaseDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.banner,_this.issues,_this.year,_this.highlighted);
}

@override
String toString() {
  final _this = this as ReleaseDto;
  return 'ReleaseDto(id: ${_this.id}, title: ${_this.title}, banner: ${_this.banner}, issues: ${_this.issues}, year: ${_this.year}, highlighted: ${_this.highlighted})';
}


}

/// @nodoc
abstract mixin class $ReleaseDtoCopyWith<$Res>  {
  factory $ReleaseDtoCopyWith(ReleaseDto value, $Res Function(ReleaseDto) _then) = _$ReleaseDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, ReleaseBannerDto banner, int issues, int year, bool highlighted
});


$ReleaseBannerDtoCopyWith<$Res> get banner;

}
/// @nodoc
class _$ReleaseDtoCopyWithImpl<$Res>
    implements $ReleaseDtoCopyWith<$Res> {
  _$ReleaseDtoCopyWithImpl(this._self, this._then);

  final ReleaseDto _self;
  final $Res Function(ReleaseDto) _then;

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? banner = null,Object? issues = null,Object? year = null,Object? highlighted = null,}) {
  return _then(ReleaseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as ReleaseBannerDto,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,highlighted: null == highlighted ? _self.highlighted : highlighted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReleaseBannerDtoCopyWith<$Res> get banner {
  
  return $ReleaseBannerDtoCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReleaseDto].
extension ReleaseDtoPatterns on ReleaseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReleaseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReleaseDto value)  $default,){
final _that = this;
switch (_that) {
case _ReleaseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReleaseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  ReleaseBannerDto banner,  int issues,  int year,  bool highlighted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
return $default(_that.id,_that.title,_that.banner,_that.issues,_that.year,_that.highlighted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  ReleaseBannerDto banner,  int issues,  int year,  bool highlighted)  $default,) {final _that = this;
switch (_that) {
case _ReleaseDto():
return $default(_that.id,_that.title,_that.banner,_that.issues,_that.year,_that.highlighted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  ReleaseBannerDto banner,  int issues,  int year,  bool highlighted)?  $default,) {final _that = this;
switch (_that) {
case _ReleaseDto() when $default != null:
return $default(_that.id,_that.title,_that.banner,_that.issues,_that.year,_that.highlighted);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReleaseDto implements ReleaseDto {
  const _ReleaseDto({required this.id, required this.title, required this.banner, required this.issues, required this.year, required this.highlighted});
  factory _ReleaseDto.fromJson(Map<String, dynamic> json) => _$ReleaseDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  ReleaseBannerDto banner;
@override final  int issues;
@override final  int year;
@override final  bool highlighted;

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReleaseDtoCopyWith<_ReleaseDto> get copyWith => __$ReleaseDtoCopyWithImpl<_ReleaseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReleaseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReleaseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.banner, banner) || other.banner == banner)&&(identical(other.issues, issues) || other.issues == issues)&&(identical(other.year, year) || other.year == year)&&(identical(other.highlighted, highlighted) || other.highlighted == highlighted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,banner,issues,year,highlighted);
}

@override
String toString() {
    return 'ReleaseDto(id: $id, title: $title, banner: $banner, issues: $issues, year: $year, highlighted: $highlighted)';
}


}

/// @nodoc
abstract mixin class _$ReleaseDtoCopyWith<$Res> implements $ReleaseDtoCopyWith<$Res> {
  factory _$ReleaseDtoCopyWith(_ReleaseDto value, $Res Function(_ReleaseDto) _then) = __$ReleaseDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, ReleaseBannerDto banner, int issues, int year, bool highlighted
});


@override $ReleaseBannerDtoCopyWith<$Res> get banner;

}
/// @nodoc
class __$ReleaseDtoCopyWithImpl<$Res>
    implements _$ReleaseDtoCopyWith<$Res> {
  __$ReleaseDtoCopyWithImpl(this._self, this._then);

  final _ReleaseDto _self;
  final $Res Function(_ReleaseDto) _then;

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? banner = null,Object? issues = null,Object? year = null,Object? highlighted = null,}) {
  return _then(_ReleaseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as ReleaseBannerDto,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,highlighted: null == highlighted ? _self.highlighted : highlighted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ReleaseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReleaseBannerDtoCopyWith<$Res> get banner {
  
  return $ReleaseBannerDtoCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// @nodoc
mixin _$ReleaseBannerDto {

 String get path; String get variant;
/// Create a copy of ReleaseBannerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReleaseBannerDtoCopyWith<ReleaseBannerDto> get copyWith => _$ReleaseBannerDtoCopyWithImpl<ReleaseBannerDto>(this as ReleaseBannerDto, _$identity);

  /// Serializes this ReleaseBannerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReleaseBannerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReleaseBannerDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReleaseBannerDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ReleaseBannerDto;
  return 'ReleaseBannerDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ReleaseBannerDtoCopyWith<$Res>  {
  factory $ReleaseBannerDtoCopyWith(ReleaseBannerDto value, $Res Function(ReleaseBannerDto) _then) = _$ReleaseBannerDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ReleaseBannerDtoCopyWithImpl<$Res>
    implements $ReleaseBannerDtoCopyWith<$Res> {
  _$ReleaseBannerDtoCopyWithImpl(this._self, this._then);

  final ReleaseBannerDto _self;
  final $Res Function(ReleaseBannerDto) _then;

/// Create a copy of ReleaseBannerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ReleaseBannerDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReleaseBannerDto].
extension ReleaseBannerDtoPatterns on ReleaseBannerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReleaseBannerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReleaseBannerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReleaseBannerDto value)  $default,){
final _that = this;
switch (_that) {
case _ReleaseBannerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReleaseBannerDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReleaseBannerDto() when $default != null:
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
case _ReleaseBannerDto() when $default != null:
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
case _ReleaseBannerDto():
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
case _ReleaseBannerDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReleaseBannerDto implements ReleaseBannerDto {
  const _ReleaseBannerDto({required this.path, required this.variant});
  factory _ReleaseBannerDto.fromJson(Map<String, dynamic> json) => _$ReleaseBannerDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ReleaseBannerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReleaseBannerDtoCopyWith<_ReleaseBannerDto> get copyWith => __$ReleaseBannerDtoCopyWithImpl<_ReleaseBannerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReleaseBannerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReleaseBannerDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ReleaseBannerDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ReleaseBannerDtoCopyWith<$Res> implements $ReleaseBannerDtoCopyWith<$Res> {
  factory _$ReleaseBannerDtoCopyWith(_ReleaseBannerDto value, $Res Function(_ReleaseBannerDto) _then) = __$ReleaseBannerDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ReleaseBannerDtoCopyWithImpl<$Res>
    implements _$ReleaseBannerDtoCopyWith<$Res> {
  __$ReleaseBannerDtoCopyWithImpl(this._self, this._then);

  final _ReleaseBannerDto _self;
  final $Res Function(_ReleaseBannerDto) _then;

/// Create a copy of ReleaseBannerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ReleaseBannerDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
