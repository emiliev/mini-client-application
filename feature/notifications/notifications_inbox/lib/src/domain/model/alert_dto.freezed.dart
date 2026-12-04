// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlertDto {

 int get id; String get headline; AlertIconDto get icon; String get topic; int get ageHours; bool get read;
/// Create a copy of AlertDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertDtoCopyWith<AlertDto> get copyWith => _$AlertDtoCopyWithImpl<AlertDto>(this as AlertDto, _$identity);

  /// Serializes this AlertDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlertDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.ageHours, _this.ageHours) || other.ageHours == _this.ageHours)&&(identical(other.read, _this.read) || other.read == _this.read));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlertDto;
  return Object.hash(runtimeType,_this.id,_this.headline,_this.icon,_this.topic,_this.ageHours,_this.read);
}

@override
String toString() {
  final _this = this as AlertDto;
  return 'AlertDto(id: ${_this.id}, headline: ${_this.headline}, icon: ${_this.icon}, topic: ${_this.topic}, ageHours: ${_this.ageHours}, read: ${_this.read})';
}


}

/// @nodoc
abstract mixin class $AlertDtoCopyWith<$Res>  {
  factory $AlertDtoCopyWith(AlertDto value, $Res Function(AlertDto) _then) = _$AlertDtoCopyWithImpl;
@useResult
$Res call({
 int id, String headline, AlertIconDto icon, String topic, int ageHours, bool read
});


$AlertIconDtoCopyWith<$Res> get icon;

}
/// @nodoc
class _$AlertDtoCopyWithImpl<$Res>
    implements $AlertDtoCopyWith<$Res> {
  _$AlertDtoCopyWithImpl(this._self, this._then);

  final AlertDto _self;
  final $Res Function(AlertDto) _then;

/// Create a copy of AlertDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? headline = null,Object? icon = null,Object? topic = null,Object? ageHours = null,Object? read = null,}) {
  return _then(AlertDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as AlertIconDto,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,ageHours: null == ageHours ? _self.ageHours : ageHours // ignore: cast_nullable_to_non_nullable
as int,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AlertDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertIconDtoCopyWith<$Res> get icon {
  
  return $AlertIconDtoCopyWith<$Res>(_self.icon, (value) {
    return _then(_self.copyWith(icon: value));
  });
}
}


/// Adds pattern-matching-related methods to [AlertDto].
extension AlertDtoPatterns on AlertDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertDto value)  $default,){
final _that = this;
switch (_that) {
case _AlertDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertDto value)?  $default,){
final _that = this;
switch (_that) {
case _AlertDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String headline,  AlertIconDto icon,  String topic,  int ageHours,  bool read)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertDto() when $default != null:
return $default(_that.id,_that.headline,_that.icon,_that.topic,_that.ageHours,_that.read);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String headline,  AlertIconDto icon,  String topic,  int ageHours,  bool read)  $default,) {final _that = this;
switch (_that) {
case _AlertDto():
return $default(_that.id,_that.headline,_that.icon,_that.topic,_that.ageHours,_that.read);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String headline,  AlertIconDto icon,  String topic,  int ageHours,  bool read)?  $default,) {final _that = this;
switch (_that) {
case _AlertDto() when $default != null:
return $default(_that.id,_that.headline,_that.icon,_that.topic,_that.ageHours,_that.read);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _AlertDto implements AlertDto {
  const _AlertDto({required this.id, required this.headline, required this.icon, required this.topic, required this.ageHours, required this.read});
  factory _AlertDto.fromJson(Map<String, dynamic> json) => _$AlertDtoFromJson(json);

@override final  int id;
@override final  String headline;
@override final  AlertIconDto icon;
@override final  String topic;
@override final  int ageHours;
@override final  bool read;

/// Create a copy of AlertDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertDtoCopyWith<_AlertDto> get copyWith => __$AlertDtoCopyWithImpl<_AlertDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertDto&&(identical(other.id, id) || other.id == id)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.ageHours, ageHours) || other.ageHours == ageHours)&&(identical(other.read, read) || other.read == read));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,headline,icon,topic,ageHours,read);
}

@override
String toString() {
    return 'AlertDto(id: $id, headline: $headline, icon: $icon, topic: $topic, ageHours: $ageHours, read: $read)';
}


}

/// @nodoc
abstract mixin class _$AlertDtoCopyWith<$Res> implements $AlertDtoCopyWith<$Res> {
  factory _$AlertDtoCopyWith(_AlertDto value, $Res Function(_AlertDto) _then) = __$AlertDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String headline, AlertIconDto icon, String topic, int ageHours, bool read
});


@override $AlertIconDtoCopyWith<$Res> get icon;

}
/// @nodoc
class __$AlertDtoCopyWithImpl<$Res>
    implements _$AlertDtoCopyWith<$Res> {
  __$AlertDtoCopyWithImpl(this._self, this._then);

  final _AlertDto _self;
  final $Res Function(_AlertDto) _then;

/// Create a copy of AlertDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? headline = null,Object? icon = null,Object? topic = null,Object? ageHours = null,Object? read = null,}) {
  return _then(_AlertDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as AlertIconDto,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,ageHours: null == ageHours ? _self.ageHours : ageHours // ignore: cast_nullable_to_non_nullable
as int,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AlertDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertIconDtoCopyWith<$Res> get icon {
  
  return $AlertIconDtoCopyWith<$Res>(_self.icon, (value) {
    return _then(_self.copyWith(icon: value));
  });
}
}


/// @nodoc
mixin _$AlertIconDto {

 String get path; String get variant;
/// Create a copy of AlertIconDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertIconDtoCopyWith<AlertIconDto> get copyWith => _$AlertIconDtoCopyWithImpl<AlertIconDto>(this as AlertIconDto, _$identity);

  /// Serializes this AlertIconDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlertIconDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertIconDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlertIconDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as AlertIconDto;
  return 'AlertIconDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $AlertIconDtoCopyWith<$Res>  {
  factory $AlertIconDtoCopyWith(AlertIconDto value, $Res Function(AlertIconDto) _then) = _$AlertIconDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$AlertIconDtoCopyWithImpl<$Res>
    implements $AlertIconDtoCopyWith<$Res> {
  _$AlertIconDtoCopyWithImpl(this._self, this._then);

  final AlertIconDto _self;
  final $Res Function(AlertIconDto) _then;

/// Create a copy of AlertIconDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(AlertIconDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertIconDto].
extension AlertIconDtoPatterns on AlertIconDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertIconDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertIconDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertIconDto value)  $default,){
final _that = this;
switch (_that) {
case _AlertIconDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertIconDto value)?  $default,){
final _that = this;
switch (_that) {
case _AlertIconDto() when $default != null:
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
case _AlertIconDto() when $default != null:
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
case _AlertIconDto():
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
case _AlertIconDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertIconDto implements AlertIconDto {
  const _AlertIconDto({required this.path, required this.variant});
  factory _AlertIconDto.fromJson(Map<String, dynamic> json) => _$AlertIconDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of AlertIconDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertIconDtoCopyWith<_AlertIconDto> get copyWith => __$AlertIconDtoCopyWithImpl<_AlertIconDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertIconDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertIconDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'AlertIconDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$AlertIconDtoCopyWith<$Res> implements $AlertIconDtoCopyWith<$Res> {
  factory _$AlertIconDtoCopyWith(_AlertIconDto value, $Res Function(_AlertIconDto) _then) = __$AlertIconDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$AlertIconDtoCopyWithImpl<$Res>
    implements _$AlertIconDtoCopyWith<$Res> {
  __$AlertIconDtoCopyWithImpl(this._self, this._then);

  final _AlertIconDto _self;
  final $Res Function(_AlertIconDto) _then;

/// Create a copy of AlertIconDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_AlertIconDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
