// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promotion_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromotionDto {

 int get id; String get name; PromotionBannerDto get banner; int get discount; int get endsInDays; bool get membersOnly;
/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromotionDtoCopyWith<PromotionDto> get copyWith => _$PromotionDtoCopyWithImpl<PromotionDto>(this as PromotionDto, _$identity);

  /// Serializes this PromotionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PromotionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromotionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.banner, _this.banner) || other.banner == _this.banner)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.endsInDays, _this.endsInDays) || other.endsInDays == _this.endsInDays)&&(identical(other.membersOnly, _this.membersOnly) || other.membersOnly == _this.membersOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PromotionDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.banner,_this.discount,_this.endsInDays,_this.membersOnly);
}

@override
String toString() {
  final _this = this as PromotionDto;
  return 'PromotionDto(id: ${_this.id}, name: ${_this.name}, banner: ${_this.banner}, discount: ${_this.discount}, endsInDays: ${_this.endsInDays}, membersOnly: ${_this.membersOnly})';
}


}

/// @nodoc
abstract mixin class $PromotionDtoCopyWith<$Res>  {
  factory $PromotionDtoCopyWith(PromotionDto value, $Res Function(PromotionDto) _then) = _$PromotionDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, PromotionBannerDto banner, int discount, int endsInDays, bool membersOnly
});


$PromotionBannerDtoCopyWith<$Res> get banner;

}
/// @nodoc
class _$PromotionDtoCopyWithImpl<$Res>
    implements $PromotionDtoCopyWith<$Res> {
  _$PromotionDtoCopyWithImpl(this._self, this._then);

  final PromotionDto _self;
  final $Res Function(PromotionDto) _then;

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? banner = null,Object? discount = null,Object? endsInDays = null,Object? membersOnly = null,}) {
  return _then(PromotionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as PromotionBannerDto,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as int,endsInDays: null == endsInDays ? _self.endsInDays : endsInDays // ignore: cast_nullable_to_non_nullable
as int,membersOnly: null == membersOnly ? _self.membersOnly : membersOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromotionBannerDtoCopyWith<$Res> get banner {
  
  return $PromotionBannerDtoCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// Adds pattern-matching-related methods to [PromotionDto].
extension PromotionDtoPatterns on PromotionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromotionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromotionDto value)  $default,){
final _that = this;
switch (_that) {
case _PromotionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromotionDto value)?  $default,){
final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  PromotionBannerDto banner,  int discount,  int endsInDays,  bool membersOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
return $default(_that.id,_that.name,_that.banner,_that.discount,_that.endsInDays,_that.membersOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  PromotionBannerDto banner,  int discount,  int endsInDays,  bool membersOnly)  $default,) {final _that = this;
switch (_that) {
case _PromotionDto():
return $default(_that.id,_that.name,_that.banner,_that.discount,_that.endsInDays,_that.membersOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  PromotionBannerDto banner,  int discount,  int endsInDays,  bool membersOnly)?  $default,) {final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
return $default(_that.id,_that.name,_that.banner,_that.discount,_that.endsInDays,_that.membersOnly);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PromotionDto implements PromotionDto {
  const _PromotionDto({required this.id, required this.name, required this.banner, required this.discount, required this.endsInDays, required this.membersOnly});
  factory _PromotionDto.fromJson(Map<String, dynamic> json) => _$PromotionDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  PromotionBannerDto banner;
@override final  int discount;
@override final  int endsInDays;
@override final  bool membersOnly;

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromotionDtoCopyWith<_PromotionDto> get copyWith => __$PromotionDtoCopyWithImpl<_PromotionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromotionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromotionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.banner, banner) || other.banner == banner)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.endsInDays, endsInDays) || other.endsInDays == endsInDays)&&(identical(other.membersOnly, membersOnly) || other.membersOnly == membersOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,banner,discount,endsInDays,membersOnly);
}

@override
String toString() {
    return 'PromotionDto(id: $id, name: $name, banner: $banner, discount: $discount, endsInDays: $endsInDays, membersOnly: $membersOnly)';
}


}

/// @nodoc
abstract mixin class _$PromotionDtoCopyWith<$Res> implements $PromotionDtoCopyWith<$Res> {
  factory _$PromotionDtoCopyWith(_PromotionDto value, $Res Function(_PromotionDto) _then) = __$PromotionDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, PromotionBannerDto banner, int discount, int endsInDays, bool membersOnly
});


@override $PromotionBannerDtoCopyWith<$Res> get banner;

}
/// @nodoc
class __$PromotionDtoCopyWithImpl<$Res>
    implements _$PromotionDtoCopyWith<$Res> {
  __$PromotionDtoCopyWithImpl(this._self, this._then);

  final _PromotionDto _self;
  final $Res Function(_PromotionDto) _then;

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? banner = null,Object? discount = null,Object? endsInDays = null,Object? membersOnly = null,}) {
  return _then(_PromotionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,banner: null == banner ? _self.banner : banner // ignore: cast_nullable_to_non_nullable
as PromotionBannerDto,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as int,endsInDays: null == endsInDays ? _self.endsInDays : endsInDays // ignore: cast_nullable_to_non_nullable
as int,membersOnly: null == membersOnly ? _self.membersOnly : membersOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromotionBannerDtoCopyWith<$Res> get banner {
  
  return $PromotionBannerDtoCopyWith<$Res>(_self.banner, (value) {
    return _then(_self.copyWith(banner: value));
  });
}
}


/// @nodoc
mixin _$PromotionBannerDto {

 String get path; String get variant;
/// Create a copy of PromotionBannerDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromotionBannerDtoCopyWith<PromotionBannerDto> get copyWith => _$PromotionBannerDtoCopyWithImpl<PromotionBannerDto>(this as PromotionBannerDto, _$identity);

  /// Serializes this PromotionBannerDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PromotionBannerDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromotionBannerDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PromotionBannerDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as PromotionBannerDto;
  return 'PromotionBannerDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $PromotionBannerDtoCopyWith<$Res>  {
  factory $PromotionBannerDtoCopyWith(PromotionBannerDto value, $Res Function(PromotionBannerDto) _then) = _$PromotionBannerDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$PromotionBannerDtoCopyWithImpl<$Res>
    implements $PromotionBannerDtoCopyWith<$Res> {
  _$PromotionBannerDtoCopyWithImpl(this._self, this._then);

  final PromotionBannerDto _self;
  final $Res Function(PromotionBannerDto) _then;

/// Create a copy of PromotionBannerDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(PromotionBannerDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PromotionBannerDto].
extension PromotionBannerDtoPatterns on PromotionBannerDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromotionBannerDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromotionBannerDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromotionBannerDto value)  $default,){
final _that = this;
switch (_that) {
case _PromotionBannerDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromotionBannerDto value)?  $default,){
final _that = this;
switch (_that) {
case _PromotionBannerDto() when $default != null:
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
case _PromotionBannerDto() when $default != null:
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
case _PromotionBannerDto():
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
case _PromotionBannerDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PromotionBannerDto implements PromotionBannerDto {
  const _PromotionBannerDto({required this.path, required this.variant});
  factory _PromotionBannerDto.fromJson(Map<String, dynamic> json) => _$PromotionBannerDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of PromotionBannerDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromotionBannerDtoCopyWith<_PromotionBannerDto> get copyWith => __$PromotionBannerDtoCopyWithImpl<_PromotionBannerDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromotionBannerDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromotionBannerDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'PromotionBannerDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$PromotionBannerDtoCopyWith<$Res> implements $PromotionBannerDtoCopyWith<$Res> {
  factory _$PromotionBannerDtoCopyWith(_PromotionBannerDto value, $Res Function(_PromotionBannerDto) _then) = __$PromotionBannerDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$PromotionBannerDtoCopyWithImpl<$Res>
    implements _$PromotionBannerDtoCopyWith<$Res> {
  __$PromotionBannerDtoCopyWithImpl(this._self, this._then);

  final _PromotionBannerDto _self;
  final $Res Function(_PromotionBannerDto) _then;

/// Create a copy of PromotionBannerDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_PromotionBannerDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
