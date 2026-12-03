// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievement_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AchievementDto {

 int get id; String get name; AchievementBadgeDto get badge; int get earnedBy; bool get secret;
/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementDtoCopyWith<AchievementDto> get copyWith => _$AchievementDtoCopyWithImpl<AchievementDto>(this as AchievementDto, _$identity);

  /// Serializes this AchievementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AchievementDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.badge, _this.badge) || other.badge == _this.badge)&&(identical(other.earnedBy, _this.earnedBy) || other.earnedBy == _this.earnedBy)&&(identical(other.secret, _this.secret) || other.secret == _this.secret));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AchievementDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.badge,_this.earnedBy,_this.secret);
}

@override
String toString() {
  final _this = this as AchievementDto;
  return 'AchievementDto(id: ${_this.id}, name: ${_this.name}, badge: ${_this.badge}, earnedBy: ${_this.earnedBy}, secret: ${_this.secret})';
}


}

/// @nodoc
abstract mixin class $AchievementDtoCopyWith<$Res>  {
  factory $AchievementDtoCopyWith(AchievementDto value, $Res Function(AchievementDto) _then) = _$AchievementDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, AchievementBadgeDto badge, int earnedBy, bool secret
});


$AchievementBadgeDtoCopyWith<$Res> get badge;

}
/// @nodoc
class _$AchievementDtoCopyWithImpl<$Res>
    implements $AchievementDtoCopyWith<$Res> {
  _$AchievementDtoCopyWithImpl(this._self, this._then);

  final AchievementDto _self;
  final $Res Function(AchievementDto) _then;

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? badge = null,Object? earnedBy = null,Object? secret = null,}) {
  return _then(AchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as AchievementBadgeDto,earnedBy: null == earnedBy ? _self.earnedBy : earnedBy // ignore: cast_nullable_to_non_nullable
as int,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AchievementBadgeDtoCopyWith<$Res> get badge {
  
  return $AchievementBadgeDtoCopyWith<$Res>(_self.badge, (value) {
    return _then(_self.copyWith(badge: value));
  });
}
}


/// Adds pattern-matching-related methods to [AchievementDto].
extension AchievementDtoPatterns on AchievementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AchievementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AchievementDto value)  $default,){
final _that = this;
switch (_that) {
case _AchievementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AchievementDto value)?  $default,){
final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  AchievementBadgeDto badge,  int earnedBy,  bool secret)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
return $default(_that.id,_that.name,_that.badge,_that.earnedBy,_that.secret);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  AchievementBadgeDto badge,  int earnedBy,  bool secret)  $default,) {final _that = this;
switch (_that) {
case _AchievementDto():
return $default(_that.id,_that.name,_that.badge,_that.earnedBy,_that.secret);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  AchievementBadgeDto badge,  int earnedBy,  bool secret)?  $default,) {final _that = this;
switch (_that) {
case _AchievementDto() when $default != null:
return $default(_that.id,_that.name,_that.badge,_that.earnedBy,_that.secret);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _AchievementDto implements AchievementDto {
  const _AchievementDto({required this.id, required this.name, required this.badge, required this.earnedBy, required this.secret});
  factory _AchievementDto.fromJson(Map<String, dynamic> json) => _$AchievementDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  AchievementBadgeDto badge;
@override final  int earnedBy;
@override final  bool secret;

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementDtoCopyWith<_AchievementDto> get copyWith => __$AchievementDtoCopyWithImpl<_AchievementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AchievementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AchievementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.earnedBy, earnedBy) || other.earnedBy == earnedBy)&&(identical(other.secret, secret) || other.secret == secret));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,badge,earnedBy,secret);
}

@override
String toString() {
    return 'AchievementDto(id: $id, name: $name, badge: $badge, earnedBy: $earnedBy, secret: $secret)';
}


}

/// @nodoc
abstract mixin class _$AchievementDtoCopyWith<$Res> implements $AchievementDtoCopyWith<$Res> {
  factory _$AchievementDtoCopyWith(_AchievementDto value, $Res Function(_AchievementDto) _then) = __$AchievementDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, AchievementBadgeDto badge, int earnedBy, bool secret
});


@override $AchievementBadgeDtoCopyWith<$Res> get badge;

}
/// @nodoc
class __$AchievementDtoCopyWithImpl<$Res>
    implements _$AchievementDtoCopyWith<$Res> {
  __$AchievementDtoCopyWithImpl(this._self, this._then);

  final _AchievementDto _self;
  final $Res Function(_AchievementDto) _then;

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? badge = null,Object? earnedBy = null,Object? secret = null,}) {
  return _then(_AchievementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as AchievementBadgeDto,earnedBy: null == earnedBy ? _self.earnedBy : earnedBy // ignore: cast_nullable_to_non_nullable
as int,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AchievementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AchievementBadgeDtoCopyWith<$Res> get badge {
  
  return $AchievementBadgeDtoCopyWith<$Res>(_self.badge, (value) {
    return _then(_self.copyWith(badge: value));
  });
}
}


/// @nodoc
mixin _$AchievementBadgeDto {

 String get path; String get variant;
/// Create a copy of AchievementBadgeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementBadgeDtoCopyWith<AchievementBadgeDto> get copyWith => _$AchievementBadgeDtoCopyWithImpl<AchievementBadgeDto>(this as AchievementBadgeDto, _$identity);

  /// Serializes this AchievementBadgeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AchievementBadgeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementBadgeDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AchievementBadgeDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as AchievementBadgeDto;
  return 'AchievementBadgeDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $AchievementBadgeDtoCopyWith<$Res>  {
  factory $AchievementBadgeDtoCopyWith(AchievementBadgeDto value, $Res Function(AchievementBadgeDto) _then) = _$AchievementBadgeDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$AchievementBadgeDtoCopyWithImpl<$Res>
    implements $AchievementBadgeDtoCopyWith<$Res> {
  _$AchievementBadgeDtoCopyWithImpl(this._self, this._then);

  final AchievementBadgeDto _self;
  final $Res Function(AchievementBadgeDto) _then;

/// Create a copy of AchievementBadgeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(AchievementBadgeDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AchievementBadgeDto].
extension AchievementBadgeDtoPatterns on AchievementBadgeDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AchievementBadgeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AchievementBadgeDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AchievementBadgeDto value)  $default,){
final _that = this;
switch (_that) {
case _AchievementBadgeDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AchievementBadgeDto value)?  $default,){
final _that = this;
switch (_that) {
case _AchievementBadgeDto() when $default != null:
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
case _AchievementBadgeDto() when $default != null:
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
case _AchievementBadgeDto():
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
case _AchievementBadgeDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AchievementBadgeDto implements AchievementBadgeDto {
  const _AchievementBadgeDto({required this.path, required this.variant});
  factory _AchievementBadgeDto.fromJson(Map<String, dynamic> json) => _$AchievementBadgeDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of AchievementBadgeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementBadgeDtoCopyWith<_AchievementBadgeDto> get copyWith => __$AchievementBadgeDtoCopyWithImpl<_AchievementBadgeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AchievementBadgeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AchievementBadgeDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'AchievementBadgeDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$AchievementBadgeDtoCopyWith<$Res> implements $AchievementBadgeDtoCopyWith<$Res> {
  factory _$AchievementBadgeDtoCopyWith(_AchievementBadgeDto value, $Res Function(_AchievementBadgeDto) _then) = __$AchievementBadgeDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$AchievementBadgeDtoCopyWithImpl<$Res>
    implements _$AchievementBadgeDtoCopyWith<$Res> {
  __$AchievementBadgeDtoCopyWithImpl(this._self, this._then);

  final _AchievementBadgeDto _self;
  final $Res Function(_AchievementBadgeDto) _then;

/// Create a copy of AchievementBadgeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_AchievementBadgeDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
